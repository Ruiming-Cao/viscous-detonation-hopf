"""Generate joint order-18 Taylor enclosures; exact rational ops, dyadic boundary rounding."""
import os,json
from hashlib import sha256
from pathlib import Path
from decimal import Decimal,localcontext
W=Path(__file__).resolve().parent
dl=os.add_dll_directory("C:/Users/Charming/anaconda3/Library/bin")
import gmpy2 as g
Q=g.mpq
S=2**320;D=2**512;bias=2**575
def rat(x):return Q(str(Decimal(str(x)))) if isinstance(x,float) else Q(x)
def pt(x):return rat(x),rat(x)
Z=pt(0)
def add(x,y):return x[0]+y[0],x[1]+y[1]
def neg(x):return -x[1],-x[0]
def sub(x,y):return x[0]-y[1],x[1]-y[0]
def mul(x,y):
    if x==Z or y==Z:return Z
    v=(x[0]*y[0],x[0]*y[1],x[1]*y[0],x[1]*y[1])
    return min(v),max(v)
def scaled(c,x):return mul(pt(c),x)
def out(x):
    lo,hi=x[0]*S,x[1]*S
    return Q(lo.numerator//lo.denominator,S),Q(-((-hi.numerator)//hi.denominator),S)
def inv(x):
    assert x[0]>0
    return 1/x[1],1/x[0]
def exp(x):
    # Decimal only proposes endpoints; the next rational comparison validates them.
    with localcontext() as ctx:
        ctx.prec=130
        bounds=[]
        for u,sign in zip(x,[-1,1]):
            d=Decimal(int(u.numerator))/Decimal(int(u.denominator))
            bounds.append(Q(str(d.exp()))+sign*Q(1,10**100))
        candidate=out(bounds)
    for q,side in zip(x,[0,1]):
        z=q/16
        assert abs(z)<=1
        term,total=Q(1),Q(1)
        for n in range(1,64):
            term=term*z/n;total+=term
        err=abs(term*z/64)*Q(65,64)
        if side==0:assert candidate[0]<=max(0,total-err)**16
        else:assert (total+err)**16<=candidate[1]
    return candidate
K=Q('9.05296050884126'),Q('9.05296050884129')
V=Q('.256021309485055003498814297118'),Q('.256021309485055003498814297119')
T=Q('.9683221204539823687079956712'),Q('.9683221204539823687079956713')
P=pt('.01246'); G=sub(T,pt('.0664'))
heat=pt('.62'); A=scaled(20,add(sub(pt(1),scaled(2,V)),P))
C=mul(scaled(20,V),sub(sub(V,pt(1)),P)); E=sub(sub(scaled('1.5',V),pt(1)),P)
def ja(x,y):return tuple(map(add,x,y))
def js(x,y):return tuple(map(sub,x,y))
def jc(c,x):return tuple(mul(c,t) for t in x)
def jm(x,y):return (mul(x[0],y[0]),)+tuple(add(mul(x[d],y[0]),mul(x[0],y[d])) for d in range(1,5))
def jo(x):return tuple(map(out,x))
def pure(v):return (v,Z,Z,Z,Z)
def jsum(seq):
    a=pure(Z)
    for x in seq:a=ja(a,x)
    return a
def conv(x,y,n):return jsum(jm(x[k],y[n-k]) for k in range(n+1))
def series(iv):
    X=[[tuple([iv[k]]+[iv[4+4*k+j] for j in range(4)])] for k in range(4)]
    u,e,z,j=X;R=[];B=[];uu=[];vv=[];en=[]
    for n in range(19):
        if n==0:
            r=out(inv(add(G,e[0][0])));br=exp(scaled('-2.5',r))
            R.append((r,)+tuple(out(mul(mul(scaled(-1,r),r),v)) for v in e[0][1:]))
            B.append((br,)+tuple(out(mul(br,scaled('-2.5',d))) for d in R[0][1:]))
        else:
            R.append(jo(jc(pt(-1),jm(R[0],jsum(jm(e[k],R[n-k]) for k in range(1,n+1))))))
            B.append(jo(jc(pt(Q(-5,2*n)),jsum(jm(jc(pt(k),R[k]),B[n-k]) for k in range(1,n+1)))))
        if n==18:break
        uu.append(conv(u,u,n))
        vv.append(ja(ja(uu[n],jc(scaled(2,V),u[n])),pure(mul(V,V) if n==0 else Z)))
        ej=jc(heat,ja(z[n],j[n]))
        en.append(ja(js(js(jc(E,u[n]),e[n]),ej),jc(pt('.5'),uu[n])))
        dz=jc(pt(20),conv(vv,j,n))
        F=[js(js(jc(A,u[n]),jc(pt(4),e[n])),jc(pt(20),uu[n])),
           ja(js(jc(C,u[n]),jc(scaled(20,V),ja(e[n],ej))),jc(pt(20),conv(u,en,n))),
           dz,js(jc(K,conv(B,z,n)),dz)]
        for seq,v in zip(X,F):seq.append(jo(jc(pt(Q(1,128*(n+1))),v)))
    return X+[R,B]
def code(x):
    z=x*S;assert z.denominator==1
    return (int(z)+2**383).to_bytes(48,'little')
def load(raw,s,b):
    def v(k,side):
        p=(2*(20*(4*s+b)+k)+side)*72
        return Q(int.from_bytes(raw[p:p+72],'little')-bias,D)
    return [(v(k,0),v(k,1)) for k in range(20)]
def ivsum(terms):
    x=Z
    for v in terms:x=add(x,v)
    return x
def main():
    raw=(W/'round2h-671-variation.bin').read_bytes()
    assert sha256(raw).hexdigest()=='e3517fd5c275c326be2a7023ab5174c942f6528f95478f482ce758db1cf1aa35'
    allbytes=bytearray();slacks={k:[] for k in ['tail','exit','strict']}
    for s in range(32):
        x,box,tail,y=[load(raw,s,k) for k in range(4)]
        entrance,tube=series(x),series(box)
        for tab in [entrance,tube]:
            for col in range(5):
                for seq in tab:
                    for cell in seq:
                        for v in cell[col]:allbytes.extend(code(v))
        for k in range(20):
            comp,col=(k,0) if k<4 else ((k-4)//4,1+(k-4)%4)
            t=tube[comp][18][col];e=add(ivsum(entrance[comp][n][col] for n in range(18)),t)
            f=tube[comp][1][col]
            for label,approx,enclosure in [('tail',t,tail[k]),('exit',e,y[k]),
                    ('strict',add(x[k],(min(0,f[0]),max(0,f[1]))),box[k])]:
                for side,slack in enumerate([approx[0]-enclosure[0],enclosure[1]-approx[1]]):
                    slacks[label].append((slack,s,k,side))
    path=W/'round2i-671-dual.bin'
    assert len(allbytes)==32*2*5*6*19*2*48
    if not path.exists() or path.read_bytes()!=allbytes:
        tmp=path.with_suffix(".partial")
        tmp.write_bytes(allbytes)
        tmp.replace(path)
    def info(v):
        q,s,k,d=v
        return dict(exact=str(q),approx=float(q),step=s,component=k,side=d)
    def result(label,v):
        return dict(tests=len(v),minimum=info(min(v)),maximum=info(max(v)),
                    failed=sum(q<0 or (q==0 and label=='strict') for q,*_ in v))
    report={k:result(k,v) for k,v in slacks.items()}
    report.update(bytes=len(allbytes),sha256=sha256(allbytes).hexdigest())
    (W/'round2i-671-dual.json').write_text(json.dumps(report,indent=2),encoding='ascii')
    print(json.dumps(report),flush=True)
if __name__=='__main__':main()
