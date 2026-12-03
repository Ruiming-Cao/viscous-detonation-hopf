"""Generate polynomial witnesses for the 16 equal panels of segment 672."""
from decimal import Decimal as R, getcontext
from pathlib import Path
from struct import iter_unpack
import argparse
import json
import runpy

w=Path(__file__).resolve().parent
old=runpy.run_path(str(w/"round2s-polynomials.py"))
getcontext().prec=115
D=old["D"]
ef,gamma,heat=old["ef"],old["gamma"],old["heat"]
ti,act,rate=R(".0664"),R("2.5"),R("9.052960508841271020253")
h=R(1)/64
add,mul,scale,diff=(old[k] for k in ("add","mul","scale","diff"))
nodes=old["nodes"]
bv,be=old["burnt_v"],old["burnt_e"]
out=w/"round2t-poly"

def series(start, time, degree, hot):
    a,b,n,j=([q] for q in start)
    gap=b[0]+ef-ti
    e=[(-act/gap).exp() if hot else R(0)]
    aa,force,gg=[],[],[]
    for k in range(degree):
        aa.append(sum(a[i]*a[k-i] for i in range(k+1)))
        force.append(aa[k]/2-b[k]-gamma*ef*a[k]-heat*n[k])
        src=rate*sum(e[i]*((1 if k==i else 0)+n[k-i]-j[k-i]) for i in range(k+1))
        mom=-(1-gamma*ef)*a[k]-aa[k]-gamma*b[k]
        energy=force[k]+sum(a[i]*force[k-i] for i in range(k+1))
        flux=(j[k]+sum((2*a[i]+aa[i])*j[k-i] for i in range(k+1)))
        for row,v in zip((a,b,n,j),(20*mom,20*energy,src,src-20*flux)):
            row.append(time*v/(k+1))
        if hot:
            gg.append(gap**2 if k==0 else 2*gap*b[k]+sum(b[i]*b[k-i] for i in range(1,k)))
            rhs=act*sum((i+1)*b[i+1]*e[k-i] for i in range(k+1))
            rhs-=sum(gg[i]*(k-i+1)*e[k-i+1] for i in range(1,k+1))
            e.append(rhs/(gg[0]*(k+1)))
        else:
            e.append(R(0))
    return a,b,n,j,e

def endpoint(p,r):
    return [sum(x*r**i for i,x in enumerate(row)) for row in p]

def write(path,content,args):
    if args.emit:
        path.write_text(content,encoding="utf8")
    elif args.check and (not path.exists() or path.read_text(encoding="utf8")!=content):
        raise ValueError(f"Different certificate: {path}")

def make():
    ap=argparse.ArgumentParser()
    ap.add_argument("--degree",type=int,default=56)
    mode=ap.add_mutually_exclusive_group()
    mode.add_argument("--emit",action="store_true")
    mode.add_argument("--check",action="store_true")
    args=ap.parse_args()
    v,e,z,j=nodes[320]
    state=(bv+v-1,be+e-ef,z+j-1,j)
    anchor=[]
    last=None
    for panel in range(16):
        hot=state[1]+ef-ti>R(".024")
        for half in range(2):
            for _ in range(8):
                step=series(state,h/16,40,state[1]+ef-ti>R(".016"))
                state=tuple(map(sum,step[:4]))
            if half==0:
                p=[[int((u*D).to_integral_value()) for u in row] for row in
                    series(state,h/2,args.degree,hot)]
        a,b,n,j,e=p
        aa=mul(a,a); v=add([D],a)
        f=add(scale(25000,aa),scale(-50000*D,b),scale(-623*D,a),scale(-31000*D,n))
        den=50000*D**3
        gas=add(scale(128*50000*D**2,diff(a)),scale(20*49377*D**2,a),
                scale(20*50000*D,aa),scale(20*10000*D**2,b))
        energy=add(scale(128*50000*D**2,diff(b)),scale(-20,mul(v,f)))
        flux=scale(20*50000,mul(mul(v,v),j))
        z=add([D],n,scale(-1,j))
        sp=add(scale(128*50000*D**2,add(diff(n),scale(-1,diff(j)))),scale(-1,flux))
        jr=add(scale(10**21,add(scale(128*50000*D**2,diff(j)),flux)),
               scale(-50000*9052960508841271020253*D,mul(e,z)))
        res=max(R(sum(map(abs,r)))/den for r in (gas,energy,sp))
        res=max(res,R(sum(map(abs,jr)))/(den*10**21))
        G=add(b,[-41*(D//10000)])
        lo=lambda p:p[0]-sum(map(abs,p[1:]))
        hi=lambda p:p[0]+sum(map(abs,p[1:]))
        d=diff(G)
        Q=add(scale(2,mul(mul(G,G),diff(e))),scale(-5*D,mul(d,e)))
        check=lo(G)>0 and hi(d)<=0 and 10**26*sum(map(abs,Q))<=2*D*lo(G)**2 if hot else 40*hi(G)<=D and 10**26*sum(map(abs,e))<=D
        L=endpoint(p,-1); U=endpoint(p,1)
        seam=(max(abs(l-r) for l,r in zip(L[:4],last[:4])) if last is not None else 0)
        anchor.append(dict(panel=panel,hot=hot,b=L[1],e=L[4],degree=args.degree,D=D))
        print(panel,"hot" if hot else "cold","res %.2e"%res,"ign",check,"gap (%.5f,%.5f)"%(R(lo(G))/D,R(hi(G))/D),"seam %.1e"%(R(seam)/D))
        last=U
        name=f"Round2tData{panel:02}"
        body="import Round2tCore\nimport Round2tIgnition\n\nnamespace HopfSpec.HotPoly\n"
        for label,row in zip(("va","eb","ns","jf","ig"),p):
            body+=f"private def p{panel:02}_{label} : List ℤ := [\n  "+",\n  ".join(map(str,row))+"]\n"
        curve=f"panel{panel:02}"
        body+=f"def {curve} : Curve := ⟨"+",".join(f"p{panel:02}_{x}" for x in ("va","eb","ns","jf","ig"))+"⟩\n"
        body+="set_option maxHeartbeats 0\nset_option maxRecDepth 100000\n"
        body+=f"theorem data{panel:02} : DataOK {curve} := by decide +kernel\n"
        branch="hotCheck" if hot else "coldCheck"
        body+=f"theorem ignition{panel:02} : PanelIgnition.{branch} {curve}.b {curve}.e := by decide +kernel\n"
        body+="end HopfSpec.HotPoly\n"
        write(out/(name+".lean"),body,args)
    write(out/"anchors.json",json.dumps(anchor,indent=2)+"\n",args)
    U=[R(u)/D for u in last]
    ends=[1+U[0]-bv-nodes[321][0],ef+U[1]-be-nodes[321][1],1+U[2]-U[3]-nodes[321][2],U[3]-nodes[321][3]]
    print("final scaled jumps:",*[round(x*10**20,4) for x in ends])

if __name__=="__main__":
    make()
