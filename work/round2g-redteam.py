"""Replay the actual 48-block subset on the frozen operator using integer arithmetic."""
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
from struct import iter_unpack
import json

WORK=Path(__file__).resolve().parent
UNIT=1<<1074


def ticks(w):
    e=(w>>52)&2047
    assert e!=2047
    f=w%(1<<52)
    return f if not e else (f+(1<<52))<<(e-1)


def outward(v,n=18):
    k=-((-v.numerator*10**n)//v.denominator)
    return f"{k//10**n}.{k%10**n:0{n}d}"


def run():
    rbytes=(WORK/"round2d-radii.f64le").read_bytes()
    assert sha256(rbytes).hexdigest()=="2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf"
    r=[ticks(w) for (w,) in iter_unpack("<Q",rbytes)]
    raw_c=(WORK/"round2f-centers.f64le").read_bytes()
    x=[tuple(map(F,row)) for row in iter_unpack("<4d",raw_c)][64:113]
    M=json.loads((WORK/"round2b-burnt-coefficients.json").read_text())["M_numerators"]
    lin=[[sum(F(a,10**15)*v for a,v in zip(row,p))-y[k] for k,row in enumerate(M)]
         for p,y in zip(x,x[1:])]
    corrected=None
    table=WORK/"round2g-propagator.json"
    if table.exists():
        payload=json.loads(table.read_text(encoding="utf-8-sig"))
        B=[[F(int(v),int(payload["B_denominator"])) for v in row] for row in payload["B_numerators"]]
        corrected=[[lin[i][k]+sum(b*u*v for b,(u,v) in zip(row,((u,v) for u in p for v in p)))
                    for k,row in enumerate(B)] for i,p in enumerate(x[:-1])]
    def ceilings(f):
        return [[-((-(abs(v).numerator<<210))//abs(v).denominator) for v in row] for row in f]
    caps=[ceilings(lin)]+([] if corrected is None else [ceilings(corrected)])
    names=["gain","square","cube","derivative","linear_jump"]+([] if corrected is None else ["quadratic_jump"])
    largest={key:(F(0),0) for key in names}
    h=sha256()
    with (WORK/"round2d-A.f64le").open("rb") as f:
        for q in range(2708):
            data=f.read(2708*8); h.update(data)
            gain=square=cube=0
            j=[0]*len(caps)
            for i,words in enumerate(iter_unpack("<4Q",data[1666*8:1858*8])):
                entries=list(map(ticks,words)); a=sum(entries); w=r[416+i]
                gain+=a*w; square+=a*w**2; cube+=a*w**3
                for n,cap in enumerate(caps): j[n]+=sum(a*b for a,b in zip(entries,cap[i]))
            out=r[q//4]
            gm=F(gain,out*UNIT); sm=F(square,out*UNIT**2); cm=F(cube,out*UNIT**3)
            values=[gm,sm*1000001**2,cm*1000001**3,138000000000*sm+F(9,10**12)*gm,
                    *(F(v,out<<210) for v in j)]
            for name,value in zip(names,values):
                if value>largest[name][0]: largest[name]=(value,q)
        assert not f.read(1)
    assert h.hexdigest()=="c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad"
    report=dict(arcs=[416,463],input_columns=[1666,1857],center_source_sha=sha256(raw_c).hexdigest(),
        matrix_sha=h.hexdigest(),weighted={name:dict(upper=outward(v),row=q,exact=str(v))
                                          for name,(v,q) in largest.items()})
    if corrected is not None:
        worst=max((abs(v)/max(map(abs,x[i])),i,k) for i,row in enumerate(corrected) for k,v in enumerate(row))
        report["corrected_jump_relative"]=dict(upper=outward(worst[0],22),arc=416+worst[1],component=worst[2])
        report["quadratic_source_sha"]=sha256(table.read_bytes()).hexdigest()
    return report

if __name__=="__main__":
    result=run()
    Path(__file__).with_suffix(".json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print({k:v["upper"] for k,v in result["weighted"].items()},result.get("corrected_jump_relative"))
