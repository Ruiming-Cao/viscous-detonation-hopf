"""Replay every center and tangent Taylor coefficient on arc 671 with a fresh implementation."""
import gzip,hashlib,json,os,struct
from fractions import Fraction as F
from pathlib import Path
W=Path(__file__).resolve().parent
dll=os.add_dll_directory("C:/Users/Charming/anaconda3/Library/bin")
import gmpy2 as g
dn=g.context(precision=144,round=g.RoundDown); up=g.context(precision=144,round=g.RoundUp)
g.set_context(g.context(precision=144))
def c(v):
    with dn: x=g.mpfr(v)
    with up: y=g.mpfr(v)
    return x,y
def range_(a,b):return c(a)[0],c(b)[1]
Z=c(0); ONE=c(1)
def add(x,y):
    with dn: a=x[0]+y[0]
    with up: b=x[1]+y[1]
    return a,b
def sub(x,y):
    with dn: a=x[0]-y[1]
    with up: b=x[1]-y[0]
    return a,b
def mul(x,y):
    if x==Z or y==Z:return Z
    with dn: a=min(i*j for i in x for j in y)
    with up: b=max(i*j for i in x for j in y)
    return a,b
def inv(x):
    assert x[0]>0
    with dn:a=1/x[1]
    with up:b=1/x[0]
    return a,b
def expo(x):
    with dn:a=g.exp(x[0])
    with up:b=g.exp(x[1])
    return a,b
assert inv(c(3))[0]<inv(c(3))[1], "rounding contexts must be applied explicitly"
V=range_(".256021309485055003498814297118",".256021309485055003498814297119")
T=range_(".9683221204539823687079956712",".9683221204539823687079956713")
K=range_("9.05296050884126","9.05296050884129")
P,Q=c(".01246"),c(".62");G=sub(T,c(".0664"))
A=mul(c(20),add(sub(ONE,mul(c(2),V)),P)); C=mul(mul(c(20),V),sub(sub(V,ONE),P))
D=sub(sub(mul(c("1.5"),V),ONE),P); V2=mul(V,V)
def jacadd(x,y):return tuple(map(add,x,y))
def jacsub(x,y):return tuple(map(sub,x,y))
def scale(a,x):return tuple(mul(a,t) for t in x)
def product(x,y):
    return (mul(x[0],y[0]),)+tuple(add(mul(x[k],y[0]),mul(x[0],y[k])) for k in range(1,len(x)))
def coeff(initial,h,p,capture=None):
    columns=len(initial[0]);zero=(Z,)*columns
    def scalar(x):return (x,)+(Z,)*(columns-1)
    def conv(x,y,n):
        v=zero
        for k in range(n+1):v=jacadd(v,product(x[k],y[n-k]))
        return v
    u,e,z,j=[[v] for v in initial]
    r=[];burn=[];uu=[];v2=[];en=[]
    for n in range(p):
        if n==0:
            r0=inv(add(e[0][0],G));dr=mul(mul(c(-1),r0),r0)
            r.append((r0,)+tuple(mul(dr,v) for v in e[0][1:]))
            x=scale(c(-2.5),r[0]); b0=expo(x[0])
            burn.append((b0,)+tuple(mul(b0,v) for v in x[1:]))
        else:
            t=zero
            for l in range(1,n+1):t=jacadd(t,product(e[l],r[n-l]))
            r.append(scale(c(-1),product(r[0],t)))
            t=zero
            for l in range(1,n+1):t=jacadd(t,product(scale(c(l),r[l]),burn[n-l]))
            burn.append(scale(mul(c(-2.5),inv(c(n))),t))
        uu.append(conv(u,u,n))
        v2.append(jacadd(jacadd(uu[n],scale(mul(c(2),V),u[n])),scalar(V2 if n==0 else Z)))
        ej=scale(Q,jacadd(z[n],j[n]))
        en.append(jacadd(jacsub(jacsub(scale(D,u[n]),e[n]),ej),scale(c(.5),uu[n])))
        dz=scale(c(20),conv(v2,j,n))
        f=[jacsub(jacsub(scale(A,u[n]),scale(c(4),e[n])),scale(c(20),uu[n])),
           jacadd(jacsub(scale(C,u[n]),scale(mul(c(20),V),jacadd(e[n],ej))),scale(c(20),conv(u,en,n))),
           dz,jacsub(scale(K,conv(burn,z,n)),dz)]
        for seq,v in zip([u,e,z,j],f):seq.append(scale(mul(h,inv(c(n+1))),v))
    if capture is not None:
        capture.extend(flatten([seq[k] for seq in (u,e,z,j)]) for k in range(p))
    low=[]
    for seq in [u,e,z,j]:
        a=zero
        for x in reversed(seq[:p]):a=jacadd(a,x)
        low.append(a)
    return low,[a[p] for a in [u,e,z,j]]
def word(b):
    sign=b[0];m=int.from_bytes(b[5:],"little");e=int.from_bytes(b[1:5],"little",signed=True)
    return g.mul_2exp(g.mpfr(m if sign==1 else -m),e)
def flatten(x): return [a[0] for a in x]+[j for a in x for j in a[1:]]
def unpack(data,dim):
    v=[(word(data[i:i+23]),word(data[i+23:i+46])) for i in range(0,len(data),46)]
    return [(v[k],)+tuple(v[4+4*k:8+4*k]) for k in range(4)] if dim==20 else [(a,) for a in v]
def fq(x):return F(*map(int,x.as_integer_ratio()))
def sha(data):return hashlib.sha256(data).hexdigest()
if __name__ == "__main__":
    result={}
    for name,dim,p in [("center",4,22),("variation",20,18)]:
        path=W/f"round2g-validated-{name}-416-672-32x{p}.trace.gz"
        buf=gzip.decompress(path.read_bytes())
        n=dim*46
        raw=buf[32+255*32*4*n:]
        assert len(raw)==32*4*n
        stages=[];checks=0;series=[]
        for s in range(32):
            x,b,t,y=[unpack(raw[(4*s+i)*n:(4*s+i+1)*n],dim) for i in range(4)]
            h=c(1/128)
            _,slope=coeff(b,ONE,1); trange=(Z[0],h[1])
            assert all(lo<u and v<hi for (lo,hi),(u,v) in zip(flatten(b),flatten(
                       [jacadd(xx,scale(trange,ff)) for xx,ff in zip(x,slope)])))
            low,_=coeff(x,h,p,capture=series); _,tail=coeff(b,h,p)
            assert tail==t,(name,s,"tail")
            assert [jacadd(l,q) for l,q in zip(low,tail)]==y,(name,s,"exit")
            if stages: assert stages[-1][-1]==flatten(x)
            assert add(V,b[0][0])[0]>0 and add(G,b[1][0])[0]>0
            stages.append([flatten(v) for v in [x,b,t,y]]);checks+=dim
        # Preserve every stage as a single signed integer on a shared exact grid.
        vals=[fq(v) for row in stages for stage in row for pair in stage for v in pair]
        den=max(q.denominator.bit_length()-1 for q in vals)
        grid=max(den, 512); width=64*((grid+63+16)//64)
        out=bytearray()
        for v in vals:
            z=v*(1<<grid);assert z.denominator==1
            out.extend((int(z)+(1<<(width-1))).to_bytes(width//8,"little"))
        dst=W/f"round2h-671-{name}.bin";dst.write_bytes(out)
        # Group by step and component, then list its p lower and p upper coefficients.
        # Preserve full precision and compare the exact coefficient sums with the
        # archived exits without imposing the MPFR addition evaluation order.
        coeffbytes=bytearray()
        for s in range(32):
            for d in range(dim):
                for side in range(2):
                    coeffs=[fq(series[s*p+n][d][side]) for n in range(p)]
                    u=sum(coeffs)+fq(stages[s][2][d][side]);y=fq(stages[s][3][d][side])
                    assert (y<=u if side==0 else u<=y)
                    for q in coeffs:
                        z=q*(1<<grid);assert z.denominator==1
                        coeffbytes.extend((int(z)+(1<<(width-1))).to_bytes(width//8,"little"))
        (W/f"round2h-671-{name}-coeff.bin").write_bytes(coeffbytes)
        result[name]=dict(dim=dim,order=p,h="1/128",steps=32,component_updates=checks,
          grid=grid,bits=width,packed=sha(out),coefficients_sha256=sha(coeffbytes),
          source_archive=sha(path.read_bytes()),raw_last_arc=sha(raw))
        print(name,result[name],flush=True)
    (W/"round2h-trace671.json").write_text(json.dumps(result,indent=2),encoding="ascii")
