"""Generate proposed cold polynomials. Every inequality used in the proof is rechecked in Lean."""
from decimal import Decimal as R, getcontext
from pathlib import Path
from struct import iter_unpack
import argparse

work = Path(__file__).resolve().parent
out = work / "round2s-poly"
getcontext().prec = 110
D = 10**70
ef, gamma, heat = R(".0623"), R(".2"), R(".62")
cv = (1+gamma)*(1+gamma*ef)
burnt_v = (cv - (cv*cv-gamma*(gamma+2)*(1+2*(1+gamma)*ef+2*heat)).sqrt()) / (gamma+2)
burnt_e = burnt_v*(1+gamma*ef-burnt_v)/gamma
nodes = [tuple(map(R.from_float, row)) for row in iter_unpack("<4d", (work/"round2f-centers.f64le").read_bytes())]

def coefficients(start, n, time, degree):
    a,b,j = ([x] for x in start)
    aa, force = [], []
    for k in range(degree):
        aa.append(sum(a[i]*a[k-i] for i in range(k+1)))
        force.append(aa[k]/2-b[k]-gamma*ef*a[k]-(heat*n if k==0 else 0))
        mom = -(1-gamma*ef)*a[k]-aa[k]-gamma*b[k]
        energy = force[k]+sum(a[i]*force[k-i] for i in range(k+1))
        flux = -(j[k]+sum((2*a[i]+aa[i])*j[k-i] for i in range(k+1)))
        for row,x in zip((a,b,j),(mom,energy,flux)):
            row.append(20*time*x/(k+1))
    return a,b,j

def add(*p):
    return [sum(r[i] for r in p if i<len(r)) for i in range(max(map(len,p)))]

def scale(s,p):
    return [s*x for x in p]

def mul(p,q):
    res=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            res[i+j]+=a*b
    return res

def diff(p):
    return [i*p[i] for i in range(1,len(p))]

def residual(a,b,j,n):
    aa=mul(a,a)
    v=add([D],a)
    f=add(scale(25000,aa),scale(-50000*D,b),scale(-623*D,a),[-31000*D*n])
    return (add(scale(8*50000*D**2,diff(a)),scale(20*49377*D**2,a),scale(20*50000*D,aa),scale(20*10000*D**2,b)),
            add(scale(8*50000*D**2,diff(b)),scale(-20,mul(v,f))),
            add(scale(8*50000*D**2,diff(j)),scale(20*50000,mul(mul(v,v),j))))

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--degree",type=int,default=110)
    mode=parser.add_mutually_exclusive_group()
    mode.add_argument("--emit",action="store_true")
    mode.add_argument("--check",action="store_true")
    args=parser.parse_args()
    for q in range(1,4):
        v,e,z,j=nodes[320+q]
        n=z+j-1
        start=(burnt_v+v-1,burnt_e+e-ef,j)
        middle=start
        for _ in range(16):
            middle=tuple(map(sum,coefficients(middle,n,R(1)/128,48)))
        rows=tuple([int((x*D).to_integral_value()) for x in p]
                   for p in coefficients(middle,n,R(1)/8,args.degree))
        ni=int((n*D).to_integral_value())
        pol=residual(*rows,ni)
        err=max(sum(map(abs,r)) for r in pol)
        left=[R(sum(x*(-1)**i for i,x in enumerate(p)))/D for p in rows]
        right=[R(sum(p))/D for p in rows]
        jumps=[1+right[0]-burnt_v-nodes[321+q][0],ef+right[1]-burnt_e-nodes[321+q][1],
               1+R(ni)/D-right[2]-nodes[321+q][2],right[2]-nodes[321+q][3]]
        print(q,"res %.2e"%(R(err)/(50000*D**3)),"init %.2e"%max(abs(a-b) for a,b in zip(start,left)),
              "energy <=",float(ef+R(sum(map(abs,rows[1])))/D),"jumps in 1e-20",[round(x*10**20,3) for x in jumps])
        if args.emit or args.check:
            names=("a","b","j")
            content="import Round2sPolyCore\n\nnamespace HopfSpec.ColdPoly\n"
            for name,p in zip(names,rows):
                content+=f"private def {name} : List ℤ := [\n  "+",\n  ".join(map(str,p))+"]\n"
            content+=f"def poly{q} : Curve := ⟨a,b,j,{ni}⟩\n"
            content+=f"set_option maxRecDepth 100000 in\nset_option maxHeartbeats 0 in\ntheorem checked{q} : localCheck poly{q} := by decide +kernel\n"
            content+="end HopfSpec.ColdPoly\n"
            path=out/f"Round2sPoly{q}.lean"
            if args.emit:
                path.write_text(content,encoding="utf8")
            elif path.read_text(encoding="utf8")!=content:
                raise ValueError(f"Generated coefficients differ from {path.name}")
if __name__=="__main__":
    main()
