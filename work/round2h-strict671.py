"""Recompute the tube's scaled first coefficients and audit both strict margins exactly."""
import hashlib,importlib.util,json
from fractions import Fraction as F
from pathlib import Path

w=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("replay671",w/"round2h-trace671.py")
t=importlib.util.module_from_spec(spec);spec.loader.exec_module(t)
p=w/"round2h-671-variation.bin";data=p.read_bytes()
assert t.sha(data)=="e3517fd5c275c326be2a7023ab5174c942f6528f95478f482ce758db1cf1aa35"
coeff_input=w/"round2h-671-variation-coeff.bin"
assert t.sha(coeff_input.read_bytes())=="475aa46ce0b1661a0c9f6de63bfe21d469f4ba5ce1ff1dad27ddbca93ff1b9d3"
den=2**512;bias=2**575
def read(s,b,k,j):
    start=72*(2*(20*(4*s+b)+k)+j)
    return F(int.from_bytes(data[start:start+72],"little")-bias,den)
def convert(q):return t.g.mpfr(t.g.mpq(q.numerator,q.denominator))
def extremum(values,fn):
    v,s,k,side=fn(values);return dict(value=str(v),approx=float(v),step=s,component=k,side=side)

buffer=bytearray(); margins=[]; relative=[]; both=0
for s in range(32):
    z=[tuple(convert(read(s,1,k,j)) for j in range(2)) for k in range(20)]
    box=[(z[k],)+tuple(z[4+4*k:8+4*k]) for k in range(4)]
    first=t.flatten(t.coeff(box,t.c(1/128),1)[1])
    for k,(a,b) in enumerate(first):
        A,B=t.fq(a),t.fq(b)
        for v in [A,B]:
            ticks=v*den;assert ticks.denominator==1
            buffer.extend((ticks.numerator+bias).to_bytes(72,"little"))
        lo=read(s,0,k,0)+min(0,A)-read(s,1,k,0)
        hi=read(s,1,k,1)-read(s,0,k,1)-max(0,B)
        both+=int(lo>0 and hi>0)
        width=read(s,1,k,1)-read(s,1,k,0)
        margins.extend([(lo,s,k,"lower"),(hi,s,k,"upper")])
        relative.extend([(lo/width,s,k,"lower"),(hi/width,s,k,"upper")])
path=w/"round2h-671-variation-first.bin";path.write_bytes(buffer)
report=dict(arc=671,steps=32,components=20,strict_components=both,strict_inequalities=sum(v>0 for v,*_ in margins),
            minimum=extremum(margins,min),maximum=extremum(margins,max),
            relative_minimum=extremum(relative,min),relative_maximum=extremum(relative,max),
            variation_sha256=t.sha(data),entrance_coeff_sha256=t.sha(coeff_input.read_bytes()),tube_first_sha256=t.sha(buffer))
(w/"round2h-671-strict-margins.json").write_text(json.dumps(report,indent=2),encoding="ascii")
print(json.dumps(report),flush=True)
