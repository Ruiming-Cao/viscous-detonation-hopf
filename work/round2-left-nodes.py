"""Reproduce the first 353 exact left archive samples and the rounded Newton centers.

The raw branch is replayed by rational Horner at exact mesh abscissae. The
Newton data are the binary64 output of round1_matching at h=1/4 and 64
DOP853 substeps, including addition of the correction to the original nodes.
Both tables are encoded with a common integer denominator; no interval
claim about the Newton operation enters the Lean proof.
"""
from fractions import Fraction as Q
from math import lcm
from pathlib import Path
import argparse
import hashlib
import json
import os
import subprocess
import tempfile
import round1_matching as r
import numpy as np


def exact_node(spline, i):
    t = Q(128+i,800)
    # PPoly mesh knots are binary64; exact comparison also resolves near-knot abscissae.
    from bisect import bisect_right
    k = bisect_right(spline.x.tolist(),t)-1
    dt = t-Q(float(spline.x[k]))
    def component(j):
        a,b,c,d = map(Q.from_float,spline.c[:,k,j])
        return ((a*dt+b)*dt+c)*dt+d
    return [component(j) for j in range(4)]


def records():
    spline=r.load_archive()
    x=np.arange(-168.,1.125,.25)
    ph=np.flatnonzero(x==0).item()
    nodes=np.empty((len(x),4))
    nodes[:ph+1]=spline(1+x[:ph+1]/200)[:,:4]
    nodes[ph+1:]=spline(x[ph+1:])[:,4:]-r.model.base
    nodes[-1,2]=1.-nodes[-1,3]
    left=r.boundary_rows()
    J,F,_=r.assemble(nodes,ph,.25,64,left,left@nodes[0],0.)
    delta=r.splu(J).solve(-F).reshape((-1,4))
    raw=[exact_node(spline,i) for i in range(353)]
    corrected=[[Q.from_float(f) for f in node] for node in (nodes+delta)[:353]]
    return raw,corrected


def build():
    raw,corr=records()
    denom=lcm(*(z.denominator for rows in (raw,corr) for vals in rows for z in vals))
    assert all(abs(v)*10**14<=19 for rows in (raw,corr) for row in rows for v in row)
    def vec(v):
        return '!['+','.join(str(int(z*denom)) for z in v)+']'
    data=['import HopfSpec.NodePropagation','','noncomputable section','namespace HopfSpec.LeftArcNodes','',
          '/-- Common denominator of the archive and floating-point candidate node tables. -/',
          f'private def den : ℤ := {denom}',
          'private abbrev Row := (Fin 4 → ℤ) × (Fin 4 → ℤ)','']
    for k in range(23):
        pairs=[f'({vec(p)},{vec(q)})' for p,q in zip(raw[16*k:16*k+16],corr[16*k:16*k+16])]
        data+=[f'private def block{k} : Array Row := #[', '  '+',\n  '.join(pairs)+']','']
    data+=['private def blocks : Array (Array Row) := #['+','.join(f'block{k}' for k in range(23))+']',
           'private def pair (i : ℕ) : Row := ((blocks[i/16]?).getD #[])[i%16]?.getD (0,0)',
           'private def good (i : ℕ) : Prop := ∀ j : Fin 4,',
           '  |(pair i).1 j| * 10^14 ≤ 19*den ∧ |(pair i).2 j| * 10^14 ≤ 19*den',
           'private instance (i : ℕ) : Decidable (good i) := by unfold good; infer_instance',
           'set_option maxRecDepth 10000','set_option maxHeartbeats 3000000','']
    for k in range(23):
        n=min(16,353-16*k)
        data+=[f'private theorem b{k} : ∀ j : Fin {n}, good ({16*k}+j.val) := by decide +kernel']
    data+=['','private theorem all_good (i : Fin 353) : good i.val := by','  have hi := i.isLt']
    for k in range(22):
        data += [f'  by_cases h{k} : i.val < {16*k+16}',f'  · have eqn : {16*k}+(i.val-{16*k})=i.val := by omega',
                 f'    exact eqn ▸ b{k} ⟨i.val-{16*k},by omega⟩']
    data+=['  have eqn : 352+(i.val-352)=i.val := by omega','  exact eqn ▸ b22 ⟨i.val-352,by omega⟩','',
           '/-- Sample at ξ = -168+i/4 of the archived centered left spline. -/',
           'def raw (i : Fin 353) : ProfilePoint := fun j => ((pair i.val).1 j : ℝ) / (den : ℝ)',
           '/-- Exact dyadic representation of the chosen Newton candidate at the same node. -/',
           'def corrected (i : Fin 353) : ProfilePoint := fun j => ((pair i.val).2 j : ℝ) / (den : ℝ)','',
           'private theorem ratio {n : ℤ} (h : |n| * 10^14 ≤ 19*den) : |(n : ℝ)/(den : ℝ)| ≤ 19/10^14 := by',
           '  have pos : (0:ℝ)<den := by norm_num [den]',
           '  rw [abs_div,abs_of_pos pos,div_le_div_iff₀ pos (by norm_num : (0:ℝ)<10^14)]',
           '  exact_mod_cast h','',
           'theorem center_bounds (i : Fin 353) : ‖raw i‖≤19/10^14 ∧ ‖corrected i‖≤19/10^14 := by',
           '  constructor',
           '  · apply (pi_norm_le_iff_of_nonneg (by norm_num)).2; intro j; exact ratio ((all_good i j).1)',
           '  · apply (pi_norm_le_iff_of_nonneg (by norm_num)).2; intro j; exact ratio ((all_good i j).2)','',
           'theorem corrected_entry {i : Fin 353} {x : ProfilePoint} (hx : ‖x-corrected i‖≤1/10^14) : ‖x‖≤2/10^13 := by',
           '  have h := norm_add_le (x-corrected i) (corrected i)',
           '  rw [sub_add_cancel] at h',
           '  linarith only [h,hx,(center_bounds i).2]','',
           '#print axioms center_bounds','#print axioms corrected_entry','end HopfSpec.LeftArcNodes','']
    meta=dict(npz=r.PIN, nodes=353,segments=352,xi=[-168,-80],
              raw_max=float(max(abs(v) for row in raw for v in row)),
              corrected_max=float(max(abs(v) for row in corr for v in row)),common_denominator=str(denom))
    return '\n'.join(data), meta


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    parser.add_argument('--lean',action='store_true',help='rebuild the node certificate and record its axiom audit')
    args=parser.parse_args()
    src,meta=build()
    path=r.WORK.parent/'outputs/LeftArcNodes.lean'
    if args.write:
        path.write_text(src,encoding='utf-8')
    assert path.read_text(encoding='utf-8')==src
    review=json.dumps(meta,indent=2)+'\nsource_sha256='+hashlib.sha256(path.read_bytes()).hexdigest()
    print(review)
    if args.lean:
        formal=Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
        lean=formal/'tooling/lean-4.19.0-windows/bin/lean.exe'
        baseline=next(line.split(': ',1)[1] for line in (path.parent/'HopfSpec-build.txt').read_text(
            encoding='utf-8').splitlines() if line.startswith('Project output (empty at start): '))
        with tempfile.TemporaryDirectory(prefix='round2-nodes-',dir=r.WORK) as tmp:
            libs=[tmp,baseline,r.WORK/'reuse-lib',*sorted((formal/'.lake/packages').glob('*/.lake/build/lib/lean'))]
            result=subprocess.run([lean,f'--root={path.parent}','-o',Path(tmp)/'LeftArcNodes.olean',path],
                env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,libs))),capture_output=True)
        report=(result.stdout+result.stderr).decode('utf-8').strip()
        print(report)
        expected=[f"'HopfSpec.LeftArcNodes.{n}' depends on axioms: [propext, Classical.choice, Quot.sound]"
                  for n in ('center_bounds','corrected_entry')]
        if result.returncode or report.splitlines()!=expected:
            raise SystemExit('Lean compilation or axiom check failed')
        version=subprocess.check_output([lean,'--version'],text=True).strip()
        (r.WORK/'round2-left-nodes.log').write_text(
            version+'\n'+review+'\nLeftArcNodes.lean exit=0\n'+report+'\n',encoding='utf-8')
