"""Extract the positive transition blocks in the first 352 rows of jumps."""
import argparse
from fractions import Fraction
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import tempfile
import numpy as np
from scipy.sparse import csc_matrix


WORK=Path(__file__).resolve().parent
BINARY=WORK/'round2e-trial-blocks.f64le'
SUMMARY=WORK/'round2e-trial-blocks.json'


def extract():
    manifest=json.loads((WORK/'round2d-freeze.json').read_text(encoding='utf-8'))
    with np.load(WORK/'round2d-frozen.npz',allow_pickle=False) as a:
        data,indices,indptr=[a[key] for key in ('J_data','J_indices','J_indptr')]
    for key,val in zip(('J_data','J_indices','J_indptr'),(data,indices,indptr)):
        assert sha256(val.tobytes()).hexdigest()==manifest['sha256'][key]
    full=csc_matrix((data,indices,indptr),shape=(2708,2708)).tocsr()
    blocks=np.zeros((352,4,4),dtype='<f8')
    for s in range(352):
        rows=full[2+4*s:2+4*(s+1)]
        assert np.all((rows.indices>=4*s)&(rows.indices<4*(s+2)))
        blocks[s]=rows[:,4*s:4*(s+1)].toarray()
        assert np.array_equal(rows[:,4*(s+1):4*(s+2)].toarray(),-np.eye(4))
    archive=json.loads((WORK/'round2b-burnt-coefficients.json').read_text(encoding='utf-8'))
    m=[[Fraction(n,10**15) for n in row] for row in archive['M_numerators']]
    total=lambda s,i:sum(abs(Fraction(blocks[s,i,j])-m[i][j]) for j in range(4))
    maximum,s,i=max((total(s,i),s,i) for s in range(352) for i in range(4))
    assert maximum < Fraction(71,10**13)
    wrong=sum(abs(Fraction(-blocks[0,0,j])-m[0][j]) for j in range(4))
    assert wrong>40
    assert np.isfinite(blocks).all()
    raw=blocks.tobytes(order='C')
    meta=dict(shape=[352,4,4],endian='little',origin='J_trial[2+4*s+k,4*s+j]',
              next_block='-I',source_sha256={k:manifest['sha256'][k] for k in ('J_data','J_indices','J_indptr')},
              binary_sha256=sha256(raw).hexdigest(),uniform_bound='71/10000000000000',
              max_exact=str(maximum),max_approx=float(maximum),worst_block=s,worst_row=i,
              reversed_sign_first_row_exact=str(wrong))
    return raw,meta


def audit(meta):
    formal=Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
    exe=formal/'tooling/lean-4.19.0-windows/bin/lean.exe'
    outputs=WORK.parent/'outputs'
    src=outputs/'MatchingTrialBlocks.lean'
    baseline=next(line.split(': ',1)[1] for line in (outputs/'HopfSpec-build.txt').read_text(
        encoding='utf-8').splitlines() if line.startswith('Project output (empty at start): '))
    with tempfile.TemporaryDirectory(prefix='round2e-trial-',dir=WORK) as tmp:
        paths=[tmp,WORK/'center-certificate-build',baseline,WORK/'reuse-lib',
               *sorted((formal/'.lake/packages').glob('*/.lake/build/lib/lean'))]
        run=subprocess.run([exe,f'--root={outputs}','-o',Path(tmp)/'MatchingTrialBlocks.olean',src],
            env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,paths))),capture_output=True)
    report=(run.stdout+run.stderr).decode('utf-8').strip()
    names=('block_error','reversed_sign_first_entry')
    expected=[f"'HopfSpec.MatchingTrialBlocks.{n}' depends on axioms: [propext, Classical.choice, Quot.sound]" for n in names]
    if run.returncode or report.splitlines()!=expected:
        raise SystemExit(report+'\nCompilation or axiom audit failed')
    log=[subprocess.check_output([exe,'--version'],text=True).strip(),
         'MatchingTrialBlocks.lean exit=0 sha256='+sha256(src.read_bytes()).hexdigest(),
         'round2e-trial-blocks.f64le sha256='+meta['binary_sha256'],*expected]
    (WORK/'round2e-trial-blocks-audit.log').write_text('\n'.join(log)+'\n',encoding='utf-8')
    print('\n'.join(log))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    parser.add_argument('--lean',action='store_true')
    args=parser.parse_args()
    raw,meta=extract()
    if args.write:
        BINARY.write_bytes(raw)
        SUMMARY.write_text(json.dumps(meta,indent=2)+'\n',encoding='utf-8')
    assert BINARY.read_bytes()==raw and json.loads(SUMMARY.read_text(encoding='utf-8'))==meta
    print(meta['binary_sha256'],meta['max_exact'],meta['worst_block'],meta['worst_row'])
    if args.lean:
        audit(meta)
