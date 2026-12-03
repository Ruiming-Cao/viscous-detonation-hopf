"""Extract an eight-step center/variation batch from the pinned 2k integer replay."""
import hashlib,json,sys
from pathlib import Path

work=Path(__file__).resolve().parent
replay=work/"round2k-replay"
manifest=(replay/"manifest.json").read_bytes()
assert hashlib.sha256(manifest).hexdigest()=="43b229bbaf1c1c77202c0f805db4f1757cbb33155288537f11775e7ed59a77a2"
chunks=json.loads(manifest)["chunks"]
round_id=sys.argv[1] if len(sys.argv)>1 else "2l"
start,stop,high,var_order={"2l":(475,487,{475},12),"2m":(487,505,{487,498,502},12),
    "2n":(505,507,set(),10)}[round_id]
def extract(kind,start,stop,max_order):
    dim=4 if kind=="center" else 20
    result={"table":bytearray(),"stages":bytearray()}
    selected=[];zero=(1<<383).to_bytes(48,"little")
    for chunk in chunks:
        lo,hi=chunk["arcs"]
        if chunk["kind"]!=kind or hi<=start or lo>=stop:continue
        assert chunk["steps"]==8
        p=chunk["order"]
        for name,desc in chunk["files"].items():
            data=(replay/desc["path"]).read_bytes()
            assert hashlib.sha256(data).hexdigest()==desc["sha256"]
            arcs=hi-lo
            width=8*(4*dim*2*72 if name=="stages" else 2*(1 if dim==4 else 5)*6*(p+1)*2*48)
            assert len(data)==arcs*width==desc["bytes"]
            cut=data[(max(start,lo)-lo)*width:(min(stop,hi)-lo)*width]
            if name=="table" and p<max_order:
                series=(p+1)*96
                assert len(cut)%series==0
                padded=bytearray()
                for j in range(0,len(cut),series):
                    padded.extend(cut[j:j+series]);padded.extend(zero*(2*(max_order-p)))
                cut=padded
            result[name].extend(cut)
        selected.extend([(i,p) for i in range(max(lo,start),min(hi,stop))])
    assert selected==[(i,(16 if i in high else 14) if kind=="center" else var_order) for i in range(start,stop)]
    files={}
    for name,buf in result.items():
        path=work/f"round{round_id}-{kind}-{name}.bin"
        if not path.exists() or path.read_bytes()!=buf:path.write_bytes(buf)
        files[name]={"bytes":len(buf),"sha256":hashlib.sha256(buf).hexdigest()}
    return dict(files=files,scope=[start,stop],steps=8,order=max_order,orders=[p for _,p in selected])
report={k:extract(k,start,stop,p) for k,p in [("center",16 if high else 14),("variation",var_order)]}
(work/f"round{round_id}-data.json").write_text(json.dumps(report,indent=2))
print(json.dumps(report))
