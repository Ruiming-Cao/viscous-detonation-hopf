"""Integer dyadic first-order existence witnesses from grouped frozen entrance boxes."""
import argparse
from fractions import Fraction as F
from pathlib import Path
import struct
import json

WORK = Path(__file__).resolve().parent
S = 1 << 42
def ceil(x,y): return -((-x)//y)
def enc(x):
    a = F(x)*S
    return a.numerator//a.denominator, ceil(a.numerator,a.denominator)
def hull(x,y): return min(x[0],y[0]),max(x[1],y[1])
def add(x,y): return x[0]+y[0],x[1]+y[1]
def neg(x): return -x[1],-x[0]
def sub(x,y): return add(x,neg(y))
def mul(x,y):
    a,b,c,d=x[0]*y[0],x[1]*y[1],x[0]*y[1],x[1]*y[0]
    return min(a,b,c,d)//S,ceil(max(a,b,c,d),S)
def inv(x):
    if x[0]<=0: raise ArithmeticError
    return S*S//x[1],ceil(S*S,x[0])
def scale(k,x): return mul(enc(k),x)
def parameter(a,b): return hull(enc(a),enc(b))
V=parameter(".256021309485055003498814297118",".256021309485055003498814297119")
T=parameter(".9683221204539823687079956712",".9683221204539823687079956713")
K=parameter("9.05296050884126","9.05296050884129")
P,Q=enc(".01246"),enc(".62")
G=sub(T,enc(".0664"))
A=scale(20,add(sub(enc(1),scale(2,V)),P))
C=scale(20,mul(V,sub(sub(V,enc(1)),P)))
D=sub(sub(scale("1.5",V),enc(1)),P)
def burn(g,mode):
    if g[0]<=0: raise ArithmeticError
    if mode=="unit": return 0,S
    if mode=="tenth": return (0,enc(".1")[1]) if g[1] <= S else (0,S)
    # 1+x <= exp(x) and exp(-x) <= 1/(1+x) for x >= 0.
    a=scale(F(5,128),inv(g))
    lo=(max(0,S-a[1]),)*2
    hi=inv((S+a[0],)*2)
    for _ in range(6): lo,hi=mul(lo,lo),mul(hi,hi)
    return lo[0],hi[1]
def field(box,mode):
    u,e,z,j=box
    v=add(V,u)
    if v[0]<=0: raise ArithmeticError
    uu=mul(u,u)
    ej=add(e,mul(Q,add(z,j)))
    dz=scale(20,mul(mul(v,v),j))
    return [sub(sub(mul(A,u),scale(4,e)),scale(20,uu)),
            add(sub(mul(C,u),scale(20,mul(V,ej))),scale(20,mul(u,add(sub(mul(D,u),ej),scale(".5",uu))))),
            dz,sub(mul(K,mul(burn(add(G,e),mode),z)),dz)]
def inside(x,y): return y[0]<=x[0] and x[1]<=y[1]
def grow(x,y):
    a,b=hull(x,y)
    d=ceil(b-a,8)+1
    return a-d,b+d
def floats(name): return [F(x) for x, in struct.iter_unpack("<d",(WORK/name).read_bytes())]
centers=floats("round2f-centers.f64le")
radii=floats("round2d-radii.f64le")
def initial(a,b):
    return [(min(enc(centers[4*(i-352)+k]-radii[i])[0] for i in range(a,b)),
             max(enc(centers[4*(i-352)+k]+radii[i])[1] for i in range(a,b))) for k in range(4)]
def try_group(a,b,n,mode):
    x=initial(a,b); data=[]
    h=enc(F(1,4*n))
    assert h[0]==h[1]
    for j in range(n):
        box=x.copy()
        for _ in range(48):
            f=field(box,mode)
            req=[add(y,mul((0,h[1]),v)) for y,v in zip(x,f)]
            if all(inside(y,z) for y,z in zip(req,box)): break
            box=[z if inside(y,z) else grow(y,z) for y,z in zip(req,box)]
        else: raise ArithmeticError
        y=[add(t,mul(h,v)) for t,v in zip(x,f)]
        data.append([box,y]); x=y
    return dict(first=a,stop=b,substeps=n,boxes=data)
def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=["unit","tenth","rational"])
    p.add_argument("--begin",type=int,default=416)
    p.add_argument("--end",type=int,default=672)
    p.add_argument("--maxsteps",type=int,default=512)
    args=p.parse_args()
    accepted=[];failed=[]
    def solve(a,b):
        n=1
        while n<=args.maxsteps:
            try:
                group=try_group(a,b,n,args.mode)
                accepted.append(group); print(a,b,n,flush=True);return
            except ArithmeticError: n*=2
        if b==a+1: failed.append(a);print("failed",a,flush=True);return
        m=(a+b)//2;solve(a,m);solve(m,b)
    solve(args.begin,args.end)
    path=WORK/f"round2g-euler-{args.mode}-{args.begin}-{args.end}-{args.maxsteps}.json"
    path.write_text(json.dumps(dict(scale=S,mode=args.mode,groups=accepted,failed=failed),separators=(",",":")),encoding="ascii")
    print("accepted groups",len(accepted),"steps",sum(g["substeps"] for g in accepted),"failed",failed,flush=True)
if __name__=="__main__": main()
