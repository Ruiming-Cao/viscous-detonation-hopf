"""Rational interval quadrature and matrix exponential for the actual burnt Jacobian.

Interval endpoints are integers divided by 2^192. Operations round outward.
Order-n jets store normalized derivatives f^(n)/n!. On each panel we integrate
the midpoint polynomial through degree n-1 and bound its last Taylor term
using the degree-n jet evaluated on the entire panel. This is an external
arithmetic verification of the integration; it is independent of scipy.
"""
from dataclasses import dataclass
from fractions import Fraction as Q
from math import factorial, isqrt
from pathlib import Path
import argparse
import hashlib
import json
import os
import subprocess
import tempfile

D=2**192

def ceil_div(a,b):
    return -((-a)//b)


@dataclass(frozen=True)
class I:
    lo: int
    hi: int

    def __post_init__(self):
        assert self.lo <= self.hi

    @classmethod
    def exact(cls,x):
        x=Q(x)*D
        return cls(x.numerator//x.denominator,ceil_div(x.numerator,x.denominator))

    def __add__(a,b):
        return I(a.lo+b.lo,a.hi+b.hi)

    def __neg__(a):
        return I(-a.hi,-a.lo)

    def __sub__(a,b):
        return a+(-b)

    def __mul__(a,b):
        terms=[x*y for x in (a.lo,a.hi) for y in (b.lo,b.hi)]
        return I(min(terms)//D,ceil_div(max(terms),D))

    def __truediv__(a,b):
        assert b.lo>0 or b.hi<0
        return a*I((D*D)//b.hi,ceil_div(D*D,b.lo))

    def sqrt(a):
        assert a.lo>0
        return I(isqrt(a.lo*D),isqrt(a.hi*D)+1)

    def exp(a):
        # |x/16|<=1; exponential-series tail after degree 60 is <=2/61!.
        # Enclose each endpoint separately using monotonicity before squaring.
        def end(x):
            assert abs(x)<=16*D
            s=I(x,x)/C(16)
            ans,term=C(1),C(1)
            for n in range(1,61):
                term=term*s/C(n)
                ans=ans+term
            err=ceil_div(2*D,factorial(61))
            ans=ans+I(-err,err)
            for _ in range(4):
                ans=ans*ans
            return ans
        return I(end(a.lo).lo,end(a.hi).hi)

    def size(a):
        return max(abs(a.lo),abs(a.hi))


C=I.exact
ZERO=C(0)
ONE=C(1)
G=C(Q(1,5))
EF=C(Q(623,10000))
QH=C(Q(31,50))
IG=C(Q(83,1250))
EA=C(Q(5,2))
NU=C(Q(1,20))
P=G*EF
B=(ONE+G)*(ONE+P)


def times(a,b):
    return [sum((a[j]*b[k-j] for j in range(k+1)),ZERO) for k in range(len(a))]


def over(a,b):
    out=[]
    for k,ak in enumerate(a):
        out.append((ak-sum((b[j]*out[k-j] for j in range(1,k+1)),ZERO))/b[0])
    return out


def constant(k,n):
    return [k]+[ZERO]*n


def fresh_temperature(z):
    n=len(z)-1
    e0=ONE+C(2)*(G+ONE)*EF+C(2)*QH
    disc=[a+b for a,b in zip(constant(B*B-G*(G+C(2))*e0,n),
                             [G*(G+C(2))*C(2)*QH*x for x in z])]
    root=[disc[0].sqrt()]
    for k in range(1,n+1):
        root.append((disc[k]-sum((root[j]*root[k-j] for j in range(1,k)),ZERO))/(C(2)*root[0]))
    v=[(p-q)/(G+C(2)) for p,q in zip(constant(B,n),root)]
    temp=[q/G for q in times(v,[p-q for p,q in zip(constant(ONE+P,n),v)])]
    return v,temp


def integrand(z0,n):
    z=[z0,ONE]+[ZERO]*(n-1)
    _,temp=fresh_temperature(z)
    temp[0]=temp[0]-IG
    assert temp[0].lo>0
    b=over(constant(EA,n),temp)
    f=[b[0].exp()]
    for k in range(1,n+1):
        f.append(sum((C(j)*b[j]*f[k-j] for j in range(1,k+1)),ZERO)/C(k))
    return over(f,z)


def integrate(panels,n):
    h=Q(1,4*panels)
    total=ZERO
    for j in range(panels):
        mid=Q(1,2)+(2*j+1)*h
        poly=integrand(C(mid),n-1)
        rem=integrand(I(C(mid-h).lo,C(mid+h).hi),n)[-1]
        val=sum((poly[k]*C(2*h**(k+1)/(k+1)) for k in range(0,n,2)),ZERO)
        err=I(-rem.size(),rem.size())*C(2*h**(n+1)/(n+1))
        total=total+val+err
    return total/C(10)


def matrix(J,n):
    # Since ||J/4||∞<=4, the exponential tail is <= 4^(n+1)/(n+1)! /(1−4/(n+2)).
    assert max(sum(v.size() for v in row) for row in J)<=16*D
    Z=[[v/C(4) for v in row] for row in J]
    M=[[C(int(i==j)) for j in range(4)] for i in range(4)]
    for k in range(n,0,-1):
        M=[[C(int(i==j))+sum((Z[i][l]*M[l][j] for l in range(4)),ZERO)/C(k)
            for j in range(4)] for i in range(4)]
    err=C(Q(4**(n+1),factorial(n+1))/(1-Q(4,n+2))).hi
    return M,[[v+I(-err,err) for v in row] for row in M]


def outward(x,places=29):
    scale=10**places
    return [str(x.lo*scale//D),str(ceil_div(x.hi*scale,D))]


def run():
    k=integrate(32,16)
    fine=integrate(64,16)
    assert k.lo <= fine.lo <= fine.hi <= k.hi
    short=integrate(16,12)
    broad=Q(905296050884126,10**14),Q(905296050884129,10**14)
    assert broad[0] <= Q(short.lo,D) <= Q(short.hi,D) <= broad[1]
    v,t=fresh_temperature([ZERO])
    v,t=v[0],t[0]
    phi=(-EA/(t-IG)).exp()
    J=[[(ONE-C(2)*v+P)/NU,-G/NU,ZERO,ZERO],
       [v*(v-ONE-P)/NU,-v/NU,-v*QH/NU,-v*QH/NU],
       [ZERO,ZERO,ZERO,v*v/NU],[ZERO,ZERO,k*phi,-v*v/NU]]
    polys={}
    for n in (24,32,40,48):
        p,L=matrix(J,n)
        polys[str(n)]=[[outward(x) for x in row] for row in p]
    M=[[14665821236384466,-3591264999032562,923417511087888,892700283084161],
       [-3477501338975382,1082962270582740,-666161283215074,-626718548565296],
       [0,0,1020935973778708,281607594538125],[0,0,121632645197878,739328379240583]]
    rows=[sum((L[i][j]-C(Q(M[i][j],10**15))).size() for j in range(4)) for i in range(4)]
    return dict(decimal_denominator="1e29",quadrature=dict(panels=32,order=16,bits=192),
        sufficient_rate_interval_numerators_1e14=['905296050884126','905296050884129'],
        reduced_16_panels_order12_rate_numerators_1e22=outward(short,22),
        refinement_64_panels_rate_numerators_1e34=outward(fine,34),
        M_numerators=M,M_denominator=str(10**15),
        L_minus_M_row_upper_1e29=[str(ceil_div(e*10**29,D)) for e in rows],
        V=outward(v),T=outward(t),phi=outward(phi),rate=outward(k),
        J=[[outward(x) for x in row] for row in J],horner=polys,
        L=[[outward(x) for x in row] for row in L])


def audit_parameters():
    work=Path(__file__).resolve().parent
    outputs=work.parent/'outputs'
    src=outputs/'BurntTightInputs.lean'
    formal=Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
    lean=formal/'tooling/lean-4.19.0-windows/bin/lean.exe'
    baseline=next(line.split(': ',1)[1] for line in (outputs/'HopfSpec-build.txt').read_text(
        encoding='utf-8').splitlines() if line.startswith('Project output (empty at start): '))
    with tempfile.TemporaryDirectory(prefix='round2b-inputs-',dir=work) as tmp:
        libs=[tmp,baseline,work/'reuse-lib',*sorted((formal/'.lake/packages').glob('*/.lake/build/lib/lean'))]
        proc=subprocess.run([lean,f'--root={outputs}','-o',Path(tmp)/'BurntTightInputs.olean',src],
            env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,libs))),capture_output=True)
    report=(proc.stdout+proc.stderr).decode('utf-8').strip()
    names=('volume_ok','temperature_ok','ignition_ok','jacobian_ok')
    expected=[f"'HopfSpec.BurntTightInputs.{n}' depends on axioms: [propext, Classical.choice, Quot.sound]" for n in names]
    if proc.returncode or report.splitlines()!=expected:
        raise SystemExit(report+'\nLean compilation or axiom check failed')
    version=subprocess.check_output([lean,'--version'],text=True).strip()
    log=[version,'source_sha256='+hashlib.sha256(src.read_bytes()).hexdigest(),'BurntTightInputs.lean exit=0',report]
    (work/'round2b-burnt-inputs.log').write_text('\n'.join(log)+'\n',encoding='utf-8')
    print(report)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--check',action='store_true',help='require exact agreement with the archived JSON')
    parser.add_argument('--lean',action='store_true',help='freshly compile the parameter and Jacobian lemmas')
    args=parser.parse_args()
    path=Path(__file__).with_suffix('.json')
    result=run()
    if args.check:
        assert json.loads(path.read_text(encoding='utf-8'))==result
    else:
        path.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print('rate:',result['rate'],'L max width / 1e29:',max(int(b)-int(a) for row in result['L'] for a,b in row))
    if args.lean:
        audit_parameters()
