"""Verify independent rational bounds and serialize little-endian integers for Lean."""
from fractions import Fraction as Q
import struct
from pathlib import Path
import json
from hashlib import sha256

w=Path(__file__).resolve().parent
p=w/"round2g-euler-rational-416-672-256.json"
src=json.loads(p.read_bytes())
S=src["scale"]
def pack(p,rows):
    p.write_bytes(b"".join(struct.pack("<Q",n) for row in rows for n in row))
    return sha256(p.read_bytes()).hexdigest()
def f64(name): return [Q(v) for v, in struct.iter_unpack("<d",(w/name).read_bytes())]
c=f64("round2f-centers.f64le"); r=f64("round2d-radii.f64le")
def initial(a,b):
    t=[]
    for k in range(4):
        lo=min((c[4*(i-352)+k]-r[i])*S for i in range(a,b))
        hi=max((c[4*(i-352)+k]+r[i])*S for i in range(a,b))
        t.append([lo.__floor__(),hi.__ceil__()])
    return t
class I:
    def __init__(self,a,b=None):
        self.l=Q(a);self.u=Q(a if b is None else b); assert self.l<=self.u
    def __add__(x,y): return I(x.l+y.l,x.u+y.u)
    def __neg__(x): return I(-x.u,-x.l)
    def __sub__(x,y): return x+-y
    def __mul__(x,y):
        v=[a*b for a in [x.l,x.u] for b in [y.l,y.u]]
        return I(min(v),max(v))
    def contains(x,y): return x.l<=y.l and y.u<=x.u
def decode(box): return [I(Q(a,S),Q(b,S)) for a,b in box]
V=I(".256021309485055003498814297118",".256021309485055003498814297119")
T=I(".9683221204539823687079956712",".9683221204539823687079956713")
K=I("9.05296050884126","9.05296050884129"); Qr=I(".62"); P=I(".01246"); G=T-I(".0664")
rows=[];groups=[];nodes=[]; vmin=gapmin=Q(10)
for idx,g in enumerate(src["groups"]):
    a,b,n=g["first"],g["stop"],g["substeps"]; h=Q(1,4*n);assert a==416+len(nodes)
    x=initial(a,b);groups.append([len(rows),n]);nodes.extend([idx]*(b-a))
    assert len(g["boxes"])==n
    for tube,leave in g["boxes"]:
        u,e,z,j=decode(tube); Vx=V+u; H=G+e;assert Vx.l>0 and H.l>0
        vmin=min(vmin,Vx.l);gapmin=min(gapmin,H.l)
        E=I(max(0,1-Q(5,128)/H.l)**64,(1+Q(5,128)/H.u)**(-64))
        ej=e+Qr*(z+j)
        dz=I(20)*(Vx*Vx)*j
        f=[I(20)*(I(1)-I(2)*V+P)*u-I(4)*e-I(20)*(u*u),
           I(20)*V*(V-I(1)-P)*u-I(20)*V*ej+I(20)*u*((I("1.5")*V-I(1)-P)*u-ej+I(".5")*(u*u)),
           dz,K*(E*z)-dz]
        for t,q,l,slope in zip(decode(x),decode(tube),decode(leave),f):
            assert q.contains(t+I(0,h)*slope) and l.contains(t+I(h)*slope)
        rows.append([k+2**63 for box in [x,tube,leave] for pair in box for k in pair]+[n])
        x=leave
assert len(rows)==1188 and len(nodes)==256 and len(groups)==77 and not src["failed"]
print("rows",pack(w/"round2g-euler-rows.bin",rows))
print("groups",pack(w/"round2g-euler-groups.bin",groups))
print("nodes",pack(w/"round2g-euler-nodes.bin",[[n] for n in nodes]))
print("physical lower bounds",float(vmin),float(gapmin))
