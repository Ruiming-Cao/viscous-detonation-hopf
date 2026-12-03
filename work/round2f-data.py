"""Reconstruct all remaining shooting centres and transition blocks from the fixed trial."""
from fractions import Fraction as Q
from hashlib import sha256
import argparse
import json
import os
import re
from pathlib import Path
import subprocess
import tempfile
import numpy as np
from scipy.sparse import csc_matrix

WORK=Path(__file__).resolve().parent
FILES=('round2f-centers.f64le','round2f-blocks.f64le')
SUMMARY=WORK/'round2f-data.json'


def verify_first_centers(trial):
    source=WORK.parent/'outputs/LeftArcNodes.lean'
    digest=sha256(source.read_bytes()).hexdigest()
    audit=(WORK/'round2-left-nodes.log').read_text(encoding='utf-8')
    assert re.search(r'^source_sha256=([a-f0-9]{64})$',audit,re.M).group(1)==digest
    text=source.read_text(encoding='utf-8')
    denominator=int(re.search(r'private def den : ℤ := (\d+)',text).group(1))
    table=re.findall(r'private def block(\d+) : Array Row := #\[(.*?)\n\n',text,re.S)
    assert [int(index) for index,_ in table]==list(range(23))
    count=0
    for index,block in table:
        rows=re.findall(r'\(!\[[^\]]+\],!\[([^\]]+)\]\)',block)
        assert len(rows)==(16 if int(index)<22 else 1)
        for row in rows:
            nums=list(map(int,row.split(',')))
            assert len(nums)==4
            for j,value in enumerate(nums):
                a,b=float(trial[count,j]).as_integer_ratio()
                assert value*b==a*denominator
            count+=1
    assert count==353
    return dict(lean_source_sha256=digest,count=353,components=1412,arithmetic='exact integer cross products',
                coordinates='LeftArcNodes.corrected versus trial[0:353,:]')


def generate():
    pinned=json.loads((WORK/'round2d-freeze.json').read_text())['sha256']
    with np.load(WORK/'round2d-frozen.npz') as archive:
        d={k:archive[k] for k in ('trial','radii','J_data','J_indices','J_indptr')}
    assert all(sha256(a.tobytes()).hexdigest()==pinned[k] for k,a in d.items())
    assert d['trial'].shape==(677,4)
    old=verify_first_centers(d['trial'])
    assert np.array_equal(d['radii'],np.fromfile(WORK/'round2d-radii.f64le',dtype='<f8'))
    c=np.ascontiguousarray(d['trial'][352:],dtype='<f8')
    J=csc_matrix((d['J_data'],d['J_indices'],d['J_indptr']),shape=(2708,2708)).tocsr()
    blocks=np.empty((324,4,4),dtype='<f8')
    for q in range(324):
        s=q+352
        rows=J[2+4*s:2+4*(s+1)]
        assert np.all((4*s<=rows.indices)&(rows.indices<4*(s+2)))
        blocks[q]=rows[:,4*s:4*(s+1)].toarray()
        assert np.array_equal(rows[:,4*(s+1):4*(s+2)].toarray(),-np.eye(4))
    assert np.isfinite(c).all() and np.isfinite(blocks).all()
    alpha=Q(427,1000)
    M=[[100083,-40000,0,0],[-38733,-51204,-31747,-31747],[0,0,0,13109],[0,0,5662,-13109]]
    failures=[]
    radii=[]
    for q,(row,weight) in enumerate(zip(c,d['radii'][352:])):
        x=list(map(Q,row)); r=max(map(abs,x))
        y=[sum(m*v for m,v in zip(a,x))/10000 for a in M]
        assert abs(x[2])==r
        radii.append(r+Q(weight))
        if max(abs(z-alpha*v) for z,v in zip(y,x))>r/1000:
            failures.append(q)
        if q<207:
            assert abs(x[0])<=r/4 and abs(x[1])<=3*r/5 and abs(x[3])<=r/3
    assert failures[0]==207
    prop=json.loads((WORK/'round2b-burnt-coefficients.json').read_text())['M_numerators']
    gaps=[max(sum(abs(Q(blocks[n,i,j])-Q(prop[i][j],10**15)) for j in range(4)) for i in range(4)) for n in range(324)]
    relative=[(v-Q(8,10**12))/Q(c[n,2]) for n,v in enumerate(gaps)]
    assert max(relative[:207])<=46 and max(relative)<=62
    batches=[(32,Q(52,10**13)),(48,Q(29,10**12)),(102,Q(1,10**8)),
             (124,Q(1,10**7)),(146,Q(1,10**6)),(155,Q(1,380000)),(182,Q(1,20000))]
    for n,r in batches:
        assert max(radii[:n])<=r
    out=[c.tobytes(),blocks.tobytes()]
    meta=dict(node_indices=[352,676],arc_indices=[352,675],shape=[[325,4],[324,4,4]],endian='little',
              sha256=dict(zip(FILES,[sha256(x).hexdigest() for x in out])),
              first_direction_failure=207,batches=[{'count':n,'radius':str(r)} for n,r in batches],
              block_growth_bounds={'base':'8/1000000000000','prefix_207':str(max(relative[:207])),
                                   'full_324':str(max(relative))},
              trial_sha256=pinned['trial'],radii_sha256=pinned['radii'],old_centers=old,
              source_jacobian={k:pinned[k] for k in ('J_data','J_indices','J_indptr')})
    return out,meta


def audit(meta):
    out=WORK.parent/'outputs'
    formal=Path('E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal')
    lean=formal/'tooling/lean-4.19.0-windows/bin/lean.exe'
    base=next(s.split(': ',1)[1] for s in (out/'HopfSpec-build.txt').read_text(encoding='utf-8').splitlines()
              if s.startswith('Project output (empty at start): '))
    modules={'TransitionNodes':('center_norm','first_center'),'TransitionNodeDirections':('physical_residual','center_components','size146'),
             'TransitionNodeBlocks':('block_error','block_error_prefix'),
             'TransitionNodeTemperature':('hot_node','cold_node'),
             'TransitionMatchingCompatibility':('old_center_vector','common_first_bounds')}
    records=[subprocess.check_output([lean,'--version'],text=True).strip()]
    records.extend(f'{k} SHA256={v}' for k,v in meta['sha256'].items())
    with tempfile.TemporaryDirectory(prefix='round2f-node-audit-',dir=WORK) as build:
        dirs=[build,WORK/'center-certificate-build',WORK/'round2e-gain-build',
              WORK/'round2d-kernel-vs3_mtoo',base,WORK/'reuse-lib',
              *sorted((formal/'.lake/packages').glob('*/.lake/build/lib/lean'))]
        for mod,names in modules.items():
            src=out/(mod+'.lean')
            section='FrozenMatching' if mod=='TransitionMatchingCompatibility' else 'TransitionNodes'
            expected=[f"'HopfSpec.{section}.{n}' depends on axioms: [propext, Classical.choice, Quot.sound]" for n in names]
            proc=subprocess.run([lean,f'--root={out}','-o',Path(build)/(mod+'.olean'),src],
                env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,dirs))),capture_output=True)
            report=(proc.stdout+proc.stderr).decode('utf-8').strip()
            if proc.returncode or report.splitlines()!=expected:
                raise SystemExit(report+'\naudit failed: '+mod)
            records.append(f'{mod}.lean exit=0 SHA256='+sha256(src.read_bytes()).hexdigest())
            records.extend(expected)
    log='\n'.join(records)+'\n'
    (WORK/'round2f-nodes-audit.log').write_text(log,encoding='utf-8')
    print(log)


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    parser.add_argument('--lean',action='store_true')
    args=parser.parse_args()
    out,meta=generate()
    if args.write:
        for path,x in zip(FILES,out):
            (WORK/path).write_bytes(x)
        SUMMARY.write_text(json.dumps(meta,indent=2)+'\n',encoding='utf-8')
    for path,x in zip(FILES,out):
        assert (WORK/path).read_bytes()==x
    assert json.loads(SUMMARY.read_text())==meta
    print(meta['sha256'])
    if args.lean:
        audit(meta)
