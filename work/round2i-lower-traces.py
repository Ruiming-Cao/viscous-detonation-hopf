"""Export per-piece VFLOW001 traces and audit all selected 464..670 arcs."""
import argparse
import gzip
import hashlib
import importlib.util
import json
import os
import struct
import subprocess
import tempfile
from fractions import Fraction
from pathlib import Path

W=Path(__file__).resolve().parent
R=W/"round2i-lower-budget"
OUT=R/"traces"

def load(alias,name):
    spec=importlib.util.spec_from_file_location(alias,W/name)
    mod=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod

t=load("trace_export","round2g-validated-trace.py")
mp=load("mpfr_replay","round2h-trace671.py")
sha=lambda x:hashlib.sha256(x).hexdigest()

def export(dim,lo,hi,n,p,report,guards,path):
    with tempfile.TemporaryDirectory(dir=OUT) as temp:
        raw=Path(temp)/"stepstates.bin"
        run=subprocess.run([t.exe,*t.base.files[:3],str(lo),str(hi),str(n),str(p),
                "4" if dim==20 else "0"],capture_output=True,check=True,
                env={**os.environ,"TAYLOR_TRACE":str(raw)})
        assert run.stdout.splitlines()==report[lo-416:hi-416]
        assert run.stderr.splitlines()==guards
        states=raw.read_bytes()
        assert len(states)==(hi-lo)*n*4*dim*46
        body=t.header_format.pack(b"VFLOW001",144,dim,lo,hi-lo,n,p)+states
        with path.open("wb") as out:
            with gzip.GzipFile(filename="",fileobj=out,mode="wb",compresslevel=6,mtime=0) as dst:
                dst.write(body)

def inspect(dim,lo,hi,n,p,report,path,inputs):
    cs,js,ws=inputs
    packed=path.read_bytes()
    raw=gzip.decompress(packed)
    width=dim*46
    assert t.header_format.unpack_from(raw)==(b"VFLOW001",144,dim,lo,hi-lo,n,p)
    assert len(raw)==32+4*width*n*(hi-lo)
    pos=32
    positive=[]
    for i in range(lo,hi):
        off=4*(i-352)
        initial=[(x,x) for x in cs[off:off+4]]
        if dim==20:
            initial=[(x-ws[i],x+ws[i]) for x,_ in initial]
            initial.extend((int(k==j),int(k==j)) for k in range(4) for j in range(4))
        prev=None
        for s in range(n):
            stages=[];chunks=[]
            for j in range(4):
                b=raw[pos:pos+width];pos+=width;chunks.append(b)
                # The legacy decoder rejects noncanonical 144-bit signs, exponents, and mantissas.
                fv=[(t.endpoint(b[k:k+23]),t.endpoint(b[k+23:k+46])) for k in range(0,width,46)]
                assert all(x<=y for x,y in fv)
                stages.append(fv)
            if prev is None:assert stages[0]==initial
            else:assert prev==chunks[0]
            prev=chunks[3]
            assert all(bl<xl<=xh<bh for (bl,bh),(xl,xh) in zip(stages[1],stages[0]))
            # Solve only the inexpensive order-one strict Picard guard independently.
            xx=mp.unpack(chunks[0],dim);bb=mp.unpack(chunks[1],dim)
            _,slope=mp.coeff(bb,mp.ONE,1)
            tr=(mp.Z[0],mp.c(1/(4*n))[1])
            image=mp.flatten([mp.jacadd(x,mp.scale(tr,f)) for x,f in zip(xx,slope)])
            box=mp.flatten(bb)
            assert all(bl<ul<=uh<bh for (bl,bh),(ul,uh) in zip(box,image)),(i,s)
            positive.append((mp.fq(mp.add(mp.V,bb[0][0])[0]),mp.fq(mp.add(mp.G,bb[1][0])[0])))
        ev=stages[3] if dim==4 else stages[3][4:]
        target=cs[off+4:off+8] if dim==4 else js[4*off:4*off+16]
        row=report[i-416].decode("ascii").split()
        assert len(row)==(13 if dim==4 else 37) and int(row[0])==i
        for k,((l,h),c) in enumerate(zip(ev,target,strict=True)):
            assert Fraction(row[1+2*k])<=l-c<=h-c<=Fraction(row[2+2*k])
    assert pos==len(raw) and all(min(a)>0 for a in zip(*positive))
    return dict(path=path.name,arcs=[lo,hi],steps=n,order=p,records=n*(hi-lo),
                sha256=sha(packed),uncompressed_sha256=sha(raw),bytes=len(raw),gzip_bytes=len(packed),
                report_sha256=sha(b"\n".join(report[lo-416:hi-416])+b"\n"),
                vol_lower=str(min(a[0] for a in positive)),gap_lower=str(min(a[1] for a in positive)))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("action",choices=["export","inspect"])
    action=parser.parse_args().action
    OUT.mkdir(exist_ok=True)
    inputs=[]
    for path,pin in zip(t.base.files[:3],t.base.pins):
        data=path.read_bytes()
        assert sha(data)==pin
        inputs.append([Fraction(x) for x, in struct.iter_unpack("<d",data)])
    selected=json.loads((R/"selected.json").read_text())
    result=dict(format="VFLOW001",scope=[464,671],precision=144,trace_exe_sha256=sha(t.exe.read_bytes()),
        source_sha256=sha(t.base.SOURCE.read_bytes()),trace_header_sha256=sha(t.header.read_bytes()),
        input_sha256=t.base.pins[:3])
    assert result["source_sha256"]==t.source_pin
    for kind,dim,p0 in (("center",4,22),("variation",20,18)):
        m=selected[kind];path=R/f"selected-{kind}.txt"
        source=path.read_bytes();report=source.splitlines()
        assert len(report)==256 and sha(source)==m["sha256"]
        groups=[]
        assert [i for a,b,c in m["pieces"] for i in range(a,b)]==list(range(464,671))
        for lo,hi,(n,p) in m["pieces"]:
            fpath=OUT/f"{kind}-{lo}-{hi}-{n}x{p}.trace.gz"
            if n==32 and p==p0:
                g=(W/f"round2g-validated-{kind}-416-672-32x{p0}.domain.txt").read_bytes().splitlines()[lo-416:hi-416]
            else:
                g=(R/f"{kind[0]}-{n}x{p}.domain").read_bytes().splitlines()[lo-464:hi-464]
            assert [int(x.split()[0]) for x in g]==list(range(lo,hi))
            if action=="export":export(dim,lo,hi,n,p,report,g,fpath)
            groups.append(inspect(dim,lo,hi,n,p,report,fpath,inputs))
        result[kind]=dict(report_sha256=m["sha256"],dimension=dim,records=sum(x["records"] for x in groups),
                          chunks=groups,compressed_bytes=sum(x["gzip_bytes"] for x in groups))
        print(kind,len(groups),result[kind]["records"],result[kind]["compressed_bytes"],flush=True)
    manifest=OUT/"manifest.json"
    if action=="export":manifest.write_text(json.dumps(result,indent=2)+"\n",encoding="ascii")
    else:assert json.loads(manifest.read_text())==result
    print("manifest",sha(manifest.read_bytes()),flush=True)
if __name__=="__main__":main()
