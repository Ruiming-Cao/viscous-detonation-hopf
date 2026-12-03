"""Build the finite rational Taylor term certificate consumed by Lean."""
import argparse
import hashlib
import json
import os
import subprocess
import tempfile
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
J_DEN=10**22
TERM_DEN=10**25


def ceil(a,b):
    return -((-a)//b)


def multiply(a,b):
    xs=[x*y for x in a for y in b]
    return min(xs),max(xs)


def matrix(rows,den):
    def cell(pair):
        a,b=pair
        return f'cell ({a}) {b-a} {den}'
    return '!!['+';\n      '.join(','.join(cell(pair) for pair in row) for row in rows)+']'


def lean_source():
    data=json.loads((ROOT/'work/round2b-burnt-coefficients.json').read_text())
    J=[]
    for row in data['J']:
        J.append([(0,0) if int(a)==int(b)==0 else (int(a)//10**7-2,ceil(int(b),10**7)+2) for a,b in row])
    # k occurs only in entry (3,2). Permit the wider rateBox independently
    # of the 32-panel quadrature; coarseCheck compares exact rational endpoints.
    lo,hi=J[3][2]
    J[3][2]=(lo-12512000,hi+12512000)
    T=[[(TERM_DEN*(i==j),TERM_DEN*(i==j)) for j in range(4)] for i in range(4)]
    terms=[T]
    for n in range(1,41):
        def entry(i,j):
            products=[multiply(J[i][k],T[k][j]) for k in range(4)]
            den=4*n*J_DEN
            return sum(x for x,_ in products)//den,ceil(sum(y for _,y in products),den)
        T=[[entry(i,j) for j in range(4)] for i in range(4)]
        terms.append(T)
    src=['import BurntTightInputs','import HopfSpec.MatrixBounds','','namespace HopfSpec.BurntQuarterTable',
         'set_option maxHeartbeats 16000000','set_option maxRecDepth 30000',
         'abbrev Boxes := Matrix (Fin 4) (Fin 4) QInterval',
         'def cell (a : ℤ) (w d : ℕ) : QInterval :=',
         '  ⟨((a:ℚ)/(d:ℚ),((a:ℚ)+(w:ℚ))/(d:ℚ)),',
         '   div_le_div_of_nonneg_right (le_add_of_nonneg_right (Nat.cast_nonneg _)) (Nat.cast_nonneg _)⟩',
         'def coarseJac : Boxes :=',matrix(J,'(10^22)')]
    for i,T in enumerate(terms):
        src.extend([f'private def term{i} : Boxes := '+matrix(T,'(10^25)')])
    src.append('def term : ℕ → Boxes')
    src.extend(f'  | {i} => term{i}' for i in range(41))
    src.extend(['  | _ => fun _ _ => cell 0 0 1',
        'def stepBox (n : ℕ) (i j : Fin 4) : QInterval :=',
        '  boxMul (NonemptyInterval.pure ((4*((n:ℚ)+1))⁻¹)) (productBox coarseJac (term n) i j)',
        'def stepCheck (n : ℕ) : Bool :=',
        '  decide (∀ i j, containedCheck (stepBox n i j) (term (n+1) i j)=true)',
        'set_option maxRecDepth 30000','set_option maxHeartbeats 16000000',
        'theorem coarseCheck : ∀ i j, containedCheck (BurntTightInputs.jacBox BurntTightInputs.rateBox i j)',
        '    (coarseJac i j) = true := by decide +kernel',
        'theorem initialCheck : ∀ i j : Fin 4, containedCheck (NonemptyInterval.pure (if i=j then 1 else 0))',
        '    (term 0 i j) = true := by decide +kernel',
        'theorem steps (n : Fin 40) : stepCheck n = true := by','  fin_cases n <;> decide +kernel',
        'def accum : ℕ → Boxes','  | 0 => term 0',
        '  | n+1 => fun i j => boxAdd (accum n i j) (term (n+1) i j)',
        'end HopfSpec.BurntQuarterTable',''])
    return '\n'.join(src)


def audit():
    work=ROOT/'work'
    outputs=ROOT/'outputs'
    formal=Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
    lean=formal/'tooling/lean-4.19.0-windows/bin/lean.exe'
    baseline=next(line.split(': ',1)[1] for line in (outputs/'HopfSpec-build.txt').read_text(
        encoding='utf-8').splitlines() if line.startswith('Project output (empty at start): '))
    reports=[subprocess.check_output([lean,'--version'],text=True).strip()]
    modules=['BurntTightInputs','BurntQuarterTable','LeftQuarterPolynomialMatrix','BurntQuarterMatrix']
    with tempfile.TemporaryDirectory(prefix='round2b-quarter-',dir=work) as tmp:
        libs=[tmp,work/'center-certificate-build',baseline,work/'reuse-lib',
              *sorted((formal/'.lake/packages').glob('*/.lake/build/lib/lean'))]
        for mod in modules:
            src=outputs/(mod+'.lean')
            result=subprocess.run([lean,f'--root={outputs}','-o',Path(tmp)/(mod+'.olean'),src],
                env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,libs))),capture_output=True)
            report=(result.stdout+result.stderr).decode('utf-8').strip()
            if result.returncode or any(msg in report for msg in ('error:', 'warning:', 'sorryAx')):
                raise SystemExit(report+'\ncompilation or axiom check failed for '+mod)
            if mod=='BurntQuarterMatrix' and report!="'HopfSpec.BurntQuarterMatrix.matrix_error_of_rate' depends on axioms: [propext, Classical.choice, Quot.sound]":
                raise SystemExit(report+'\nunexpected final axiom output')
            reports.append(f'{mod}.lean exit=0 sha256='+hashlib.sha256(src.read_bytes()).hexdigest())
            if report:
                reports.append(report)
    (work/'round2b-quarter-matrix.log').write_text('\n'.join(reports)+'\n',encoding='utf-8')
    print('\n'.join(reports))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    parser.add_argument('--lean',action='store_true',help='build the parameter, table and polynomial bridge modules')
    args=parser.parse_args()
    path=ROOT/'outputs/BurntQuarterTable.lean'
    source=lean_source()
    if args.write:
        path.write_text(source,encoding='utf-8')
    assert path.read_text(encoding='utf-8')==source
    if args.lean:
        audit()
