"""Exact prefix diagnostics for the continuation from global node 352."""
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
from struct import iter_unpack
import json
import re

WORK=Path(__file__).resolve().parent
OUT=WORK.parent/"outputs"
UNIT=1<<1074


def ticks(x):
    exp=(x>>52)&2047
    assert exp!=2047
    a=x%2**52
    return a if not exp else ((1<<52)+a)<<(exp-1)


def main():
    a_path=WORK/"round2d-A.f64le"
    w_path=WORK/"round2d-radii.f64le"
    c_path=WORK/"round2f-centers.f64le"
    raw_w=w_path.read_bytes()
    raw_c=c_path.read_bytes()
    sha=lambda b:sha256(b).hexdigest()
    assert sha(raw_w)=="2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf"
    w=[ticks(v) for (v,) in iter_unpack("<Q",raw_w)]
    c=[[F(v) for v in row] for row in iter_unpack("<4d",raw_c)]
    assert len(w)==677 and len(c)==325
    norm=[max(map(abs,row)) for row in c]
    coeff=re.search(r"dyadicNumerator[^=]+:=\s*!!\[([^\]]+)\]",
                    (OUT/"LeftArcDyadicJump.lean").read_text(encoding="utf-8-sig"))[1]
    m=[list(map(int,row.split(","))) for row in coeff.split(";")]
    jump=[[abs(sum(F(a,10**15)*y for a,y in zip(row,c[i]))-c[i+1][k])
            for k,row in enumerate(m)] for i in range(64)]
    ratio=max((v/norm[i]**2,i,k) for i,rr in enumerate(jump) for k,v in enumerate(rr))
    assert ratio[0] < 2
    assert all(norm[i]*UNIT<=1000001*w[352+i] for i in range(64))
    # Compute componentwise input ceilings with an outward rounding below 2^-210.
    def cap(n): return -((-(n.numerator<<210))//n.denominator)
    chosen=(2,16,32,48,64)
    cs=(48,64,144,960,49600)
    limits={C:[[cap(jump[i][k]+F(564,10**15)*norm[i]+C*norm[i]**2)
                for k in range(4)] for i in range(64)] for C in cs}
    peak={}
    def update(key,i,x,y):
        a,b,j=peak.get(key,(0,1,0))
        if x*b>a*y: peak[key]=(x,y,i)
    h=sha256()
    with a_path.open("rb") as f:
        for q in range(2708):
            row=f.read(2708*8); h.update(row)
            vals=iter_unpack("<4Q",row[8*1410:8*(1410+64*4)])
            y={C:0 for C in cs}
            gain=square=0
            for i,words in enumerate(vals):
                v=list(map(ticks,words)); width=w[352+i]
                gain+=sum(v)*width
                square+=sum(v)*(1000001*width)**2
                for C in cs: y[C]+=sum(a*b for a,b in zip(v,limits[C][i]))
                if i+1 in chosen:
                    update((i+1,"gain"),q,gain,UNIT*w[q//4])
                    update((i+1,"square"),q,square,UNIT**2*w[q//4])
                    for C in cs: update((i+1,str(C)),q,y[C],w[q//4]<<210)
        assert not f.read(1)
    assert h.hexdigest()=="c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad"
    def stats(record):
        a,b,j=record
        s=-((-a*10**14)//b)
        return dict(worst_row=j,upper14=f"{s//10**14}.{s%10**14:014d}",exact=str(F(a,b)))
    data=dict(matrix_sha=h.hexdigest(),weights_sha=sha(raw_w),centers_sha=sha(raw_c),
              maximum_center_linear_jump_ratio=dict(exact=str(ratio[0]),global_node=352+ratio[1],component=ratio[2]),
              first_outside_old_ball=352+next(i for i,x in enumerate(norm) if x>F(2,10**13)),
              prefix={n:{key:stats(peak[(n,key)]) for key in ["gain","square",*map(str,cs)]} for n in chosen})
    Path(__file__).with_suffix(".json").write_text(json.dumps(data,indent=2)+"\n",encoding="utf-8")
    for n,item in data["prefix"].items():
        print(n,{k:v["upper14"] for k,v in item.items()})


if __name__=="__main__":
    main()
