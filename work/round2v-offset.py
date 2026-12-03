"""Recreate the exact-integer trial curves for one-sided cold endpoint secants."""
import argparse
import runpy
import struct
from decimal import Decimal as R
from pathlib import Path

w=Path(__file__).resolve().parent
old=runpy.run_path(str(w/"round2s-polynomials.py"))
D=old["D"]
coefs=old["coefficients"]
nodes=old["nodes"]
ef=old["ef"]
bv=old["burnt_v"]
be=old["burnt_e"]
out=w/"round2v-cert"
h=R(1)/10**10
blocks=list(struct.iter_unpack("<16d",(w/"round2f-blocks.f64le").read_bytes()))
def make(q,l):
    v,e,z,j=nodes[320+q]
    if l==0: v+=h
    if l==1: e+=h
    if l==2: z+=h
    if l==3: j+=h
    n=z+j-1
    mid=(bv+v-1,be+e-ef,j)
    for _ in range(16):
        mid=tuple(map(sum,coefs(mid,n,R(1)/128,48)))
    rows=[[int((x*D).to_integral_value()) for x in p] for p in coefs(mid,n,R(1)/8,110)]
    ni=int((n*D).to_integral_value())
    dec=[R(sum(p))/D for p in rows]
    right=[1+dec[0],ef+dec[1],1+R(ni)/D-dec[2],dec[2]]
    return rows,ni,right

def emit(q,l,rows,ni,check):
    name=f"p{q}{l}"
    module=f"Round2vOffset{q}{l}"
    lines=["import Round2sPolyNodes", "import Round2sNodes","namespace HopfSpec.ColdPoly",
           "open TransitionNodes Round2sNodes"]
    for col,p in zip("abj",rows):
        lines.append(f"private def {name}{col} : List ℤ := ["+",\n".join(map(str,p))+"]")
    lines+=[f"def {name} : Curve := ⟨{name}a,{name}b,{name}j,{ni}⟩",
        "set_option maxRecDepth 100000","set_option maxHeartbeats 0",
        f"theorem {name}_data : localCheck {name} := by decide +kernel",
        f"theorem {name}_in : entryOK {q} (fun k : Fin 4 => endpointQ {name} (-1) k - (if k={l} then 1/10^10 else 0)) := by decide +kernel",
        f"theorem {name}_out : ∀ k : Fin 4, |endpointQ {name} 1 k - endpointQ (tailCurve {q-1}) 1 k - (1/10^10)*rawBlock {320+q} k {l}| ≤ 1/10^19 := by decide +kernel",
        "end HopfSpec.ColdPoly"]
    txt="\n".join(lines)+"\n"
    path=out/(module+".lean")
    if check:
        if path.read_text(encoding="utf8")!=txt: raise ValueError(path)
    else: path.write_text(txt,encoding="utf8")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--check",action="store_true")
    args=parser.parse_args()
    for q in (1,2,3):
        _,_,base=make(q,-1)
        for l in range(4):
            rows,ni,right=make(q,l)
            err=max(abs(right[k]-base[k]-h*R.from_float(blocks[320+q][4*k+l])) for k in range(4))
            print(q,l,"end mismatch",float(err),flush=True)
            assert err<R(1)/10**19
            emit(q,l,rows,ni,args.check)
