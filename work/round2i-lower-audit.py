"""Audit selected signed intervals, domain guards and all old/new exact row budgets."""
import hashlib
import json
import struct
from fractions import Fraction as F
from pathlib import Path

W=Path(__file__).resolve().parent
R=W/"round2i-lower-budget"
meta=json.loads((R/"selected.json").read_text())
weights=[F(v) for v, in struct.iter_unpack("<d",(W/"round2d-radii.f64le").read_bytes())]
caps=[]
for v,kind in enumerate(("center","variation")):
    m=meta[kind]
    source=R/f"selected-{kind}.txt"
    assert hashlib.sha256(source.read_bytes()).hexdigest()==m["sha256"]
    old=W/f"round2g-validated-{kind}-416-672-32x{18 if v else 22}.txt"
    og=old.with_suffix(".domain.txt").read_bytes().splitlines()
    baseline=old.read_bytes().splitlines()
    configurations={i:(n,p) for lo,hi,(n,p) in m["pieces"] for i in range(lo,hi)}
    assert sorted(configurations)==list(range(464,671))
    rows=[];guards=[]
    for i,line in enumerate(source.read_bytes().splitlines(),416):
        conf=configurations.get(i)
        raw=baseline[i-416];guard=og[i-416]
        if conf and conf!=(32,18 if v else 22):
            c=R/f"{'v' if v else 'c'}-{conf[0]}x{conf[1]}"
            raw=c.with_suffix(".txt").read_bytes().splitlines()[i-464]
            guard=c.with_suffix(".domain").read_bytes().splitlines()[i-464]
        assert raw==line
        node,vol,gap=guard.split()
        fields=line.split()
        assert int(node)==i==int(fields[0]) and len(fields)==(37 if v else 13)
        guards.append((F(vol.decode()),F(gap.decode())))
        assert all(u>0 for u in guards[-1])
        coords=[]
        for j in range(16 if v else 4):
            lo,hi=[F(a.decode()) for a in fields[1+2*j:3+2*j]]
            assert lo<=hi
            coords.append(max(-lo,hi))
        r=[sum(coords[4*k:4*k+4])*weights[i] for k in range(4)] if v else coords
        rows.extend([(x*(1<<210)).__ceil__() for x in r])
    assert len(rows)==1024 and len(guards)==256
    m["domain_lower"]=[str(min(col)) for col in zip(*guards)]
    caps.append(rows)
worst={(v,start):(F(-1),0) for v in range(2) for start in (416,464)}
with (W/"round2d-A.f64le").open("rb") as f:
    digest=hashlib.sha256()
    for q in range(2708):
        row=f.read(8*2708);digest.update(row)
        coeff=[]
        for word, in struct.iter_unpack("<Q",row[8*(2+4*416):8*(2+4*672)]):
            e=(word>>52)%2048
            m=word%2**52
            assert e<2047
            coeff.append((m+(1<<52))<<(e-1) if e else m)
        for v in range(2):
            local=[x*y for x,y in zip(coeff,caps[v])]
            for start in (416,464):
                u=F(sum(local[4*(start-416):]),1<<(1074+210))/weights[q//4]
                worst[v,start]=max(worst[v,start],(u,q))
    assert not f.read(1)
assert digest.hexdigest()=="c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad"
for (v,start),(u,q) in worst.items():
    m=meta[("center","variation")[v]]
    m[f"maximum_{start}_through_671"]=dict(exact=str(u),row=q,decimal=float(u))
    print(v,start,q,float(u),flush=True)
(R/"selected-audit.json").write_text(json.dumps(meta,indent=2))
