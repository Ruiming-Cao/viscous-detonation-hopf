"""Generate one global auxiliary polynomial for the certified rate integral."""
from fractions import Fraction as Q
from pathlib import Path
import argparse
import hashlib
import json
import os
import subprocess
import tempfile

ROOT=Path(__file__).resolve().parents[1]
DEN=10**36


def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]


def scale(a,k):
    return [x*k for x in a]


def mul(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j]+=x*y
    return out


def deriv(a):
    return [i*x for i,x in enumerate(a) if i]


def coefficients(n):
    V=[Q(7,50),Q(1,25)]
    Z=add(add(scale(mul(V,V),Q(275,31)),scale(V,Q(-4899,500))),[Q(29869,15500)])
    H=add(scale(mul(V,add([Q(50623,50000)],scale(V,-1))),5),[Q(-83,1250)])
    A=mul(Z,mul(H,H))
    B=scale(mul(Z,deriv(H)),Q(-5,2))
    C=scale(mul(deriv(Z),mul(H,H)),-1)
    P=[Q(0)]
    for k in range(n):
        known=(C[k] if k<len(C) else 0)
        known+=sum(A[i]*(k+1-i)*P[k+1-i] for i in range(1,min(len(A),k+1)))
        known+=sum(B[i]*P[k-i] for i in range(min(len(B),k+1)))
        val=-known/(A[0]*(k+1))
        P.append(Q(round(val*DEN),DEN))
    E=add(add(mul(A,deriv(P)),mul(B,P)),C)
    return Z,H,A,B,C,P,E


def generated():
    z,h,a,b,c,p,e=coefficients(48)
    nums=[int(x*DEN) for x in p]
    l1=sum(map(abs,e))
    assert l1 < Q(1,10**23)
    lean=['import RatePolynomialOps','','namespace HopfSpec.RatePrimitiveData',
          'def coeff : List ℚ := [']
    lean.extend('  '+str(x) + (' ,' if i<48 else ']') for i,x in enumerate(nums))
    # Common denominator is fixed, so the kernel need only verify rationals.
    lean[3]='def coeff : List ℚ := (['
    lean[-1]+=' : List ℤ).map (fun n => (n:ℚ)/10^36)'
    lean+=['noncomputable def P (t : ℝ) : ℝ := eval coeff t','noncomputable def P\' (t : ℝ) : ℝ := eval (diff coeff) t',
           'def zpoly : List ℚ := [565117/775000,-113369/387500,11/775]',
           'def hpoly : List ℚ := [272161/500000,36623/250000,-1/125]',
           'def residual : List ℚ :=','  let hh := prod hpoly hpoly',
           '  let a := prod zpoly hh','  let b := prod ([-5/2] : List ℚ) (prod zpoly (diff hpoly))',
           '  let c := prod ([-1] : List ℚ) (prod (diff zpoly) hh)',
           '  plus (plus (prod a (diff coeff)) (prod b coeff)) c',
           'set_option maxRecDepth 20000','set_option maxHeartbeats 16000000',
           'theorem residual_l1 : l1 residual ≤ 1/10^23 := by decide +kernel',
           'theorem P_hasDeriv (t : ℝ) : HasDerivAt P (P\' t) t := hasDeriv_eval coeff t',
           'theorem residual_ok {t : ℝ} (ht : |t|≤1) : |eval residual t|≤1/10^23 := by',
           '  have h : (l1 residual:ℝ) ≤ ((1/10^23:ℚ):ℝ) := Rat.cast_le.mpr residual_l1',
           '  exact (eval_bound residual ht).trans (by simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using h)',
           '#print axioms residual_l1','#print axioms residual_ok','end HopfSpec.RatePrimitiveData','']
    return '\n'.join(lean), {'degree':48,'denominator':str(DEN),'numerators':list(map(str,nums)),
         'residual_l1':[str(l1.numerator),str(l1.denominator)],'normalized_t':'25*v-7/2'}


def audit():
    work=ROOT/'work'
    outputs=ROOT/'outputs'
    formal=Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
    lean=formal/'tooling/lean-4.19.0-windows/bin/lean.exe'
    baseline=next(line.split(': ',1)[1] for line in (outputs/'HopfSpec-build.txt').read_text(
        encoding='utf-8').splitlines() if line.startswith('Project output (empty at start): '))
    records=[subprocess.check_output([lean,'--version'],text=True).strip()]
    with tempfile.TemporaryDirectory(prefix='round2c-primitive-',dir=work) as tmp:
        libs=[tmp,work/'center-certificate-build',baseline,work/'reuse-lib',
              *sorted((formal/'.lake/packages').glob('*/.lake/build/lib/lean'))]
        modules={'RatePolynomialOps':(), 'RatePrimitiveData':('residual_l1','residual_ok'),
                 'RatePrimitiveResidual':('cleared_residual',)}
        for mod,names in modules.items():
            src=outputs/(mod+'.lean')
            run=subprocess.run([lean,f'--root={outputs}','-o',Path(tmp)/(mod+'.olean'),src],
                env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,libs))),capture_output=True)
            report=(run.stdout+run.stderr).decode('utf-8').strip()
            expected=[f"'HopfSpec.RatePrimitiveData.{n}' depends on axioms: [propext, Classical.choice, Quot.sound]" for n in names]
            if run.returncode or report.splitlines()!=expected:
                raise SystemExit(report+'\nCompilation or axiom audit failed in '+mod)
            records.append(f'{mod}.lean exit=0 sha256='+hashlib.sha256(src.read_bytes()).hexdigest())
            records.extend(expected)
    txt='\n'.join(records)+'\n'
    (work/'round2c-primitive-audit.log').write_text(txt,encoding='utf-8')
    print(txt)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    parser.add_argument('--lean',action='store_true')
    args=parser.parse_args()
    src,data=generated()
    source=ROOT/'outputs/RatePrimitiveData.lean'
    out=ROOT/'work/round2c-primitive.json'
    if args.write:
        source.write_text(src,encoding='utf-8')
        out.write_text(json.dumps(data,indent=2)+'\n',encoding='utf-8')
    assert source.read_text(encoding='utf-8')==src
    assert json.loads(out.read_text(encoding='utf-8'))==data
    print('degree',data['degree'],'residual l1',data['residual_l1'])
    if args.lean:
        audit()
