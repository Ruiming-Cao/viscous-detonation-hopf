"""Freeze the trial preconditioner and diagnose its action in the chosen norm."""
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import argparse
import json
import sys

import round1_matching as match
import numpy as np
import scipy
from scipy.sparse import csc_matrix

WORK=Path(__file__).resolve().parent
ARCHIVE=WORK/'round2d-frozen.npz'
MATRIX=WORK/'round2d-A.f64le'
RADII=WORK/'round2d-radii.f64le'
RESULT=WORK/'round2d-freeze.json'


def assemble():
    grid=np.arange(-168.,1.125,.25)
    phase=np.flatnonzero(grid==0).item()
    spline=match.load_archive()
    nodes=np.empty((len(grid),4))
    nodes[:phase+1]=spline(1+grid[:phase+1]/200)[:,:4]
    nodes[phase+1:]=spline(grid[phase+1:])[:,4:]-match.model.base
    nodes[-1,2]=1-nodes[-1,3]
    left=match.boundary_rows()
    J,F,_=match.assemble(nodes,phase,.25,64,left,left@nodes[0],0.)
    delta=match.splu(J).solve(-F).reshape((-1,4))
    trial=nodes+delta
    trial[-1,2]=1-trial[-1,3]
    J,_,_=match.assemble(trial,phase,.25,64,left,left@trial[0],0.)
    lu=match.splu(J)
    P=np.stack([match.free_coordinates(e) for e in np.eye(4)],axis=1)
    lh=.5*min((np.array([1e-31,1e-29])-abs(P@delta[0]))/abs(P).sum(axis=1))
    rh=.5*(1e-15-max(abs(delta[-1,[0,1,3]])))
    radii=np.maximum(lh,np.minimum(1e-10,1e-6*np.abs(trial).max(axis=1)))
    radii[0],radii[-1]=lh,rh
    A=np.empty((J.shape[0],J.shape[0]),dtype='<f8')
    for start in range(0,J.shape[0],48):
        ids=np.arange(start,min(start+48,J.shape[0]))
        rhs=np.zeros((J.shape[0],len(ids)))
        rhs[ids,np.arange(len(ids))]=1.
        A[ids]=lu.solve(rhs,trans='T').T
    assert np.all(np.isfinite(A)) and np.all(radii>0)
    return dict(A=A,radii=radii.astype('<f8'),trial=trial.astype('<f8'),J_data=J.data.astype('<f8'),
                J_indices=J.indices.astype('<i4'),J_indptr=J.indptr.astype('<i4'))


def digest(x):
    return sha256(x.tobytes(order='C')).hexdigest()


def exact_row(A,J,weights,i):
    a=[Fraction.from_float(x) for x in A[i]]
    w=[Fraction.from_float(x) for x in weights]
    norm=Fraction(0)
    biggest=(Fraction(0),0)
    for j in range(len(weights)):
        sl=slice(J.indptr[j],J.indptr[j+1])
        value=Fraction(int(i==j))-sum((a[k]*Fraction.from_float(c) for k,c in zip(J.indices[sl],J.data[sl]) if c),Fraction(0))
        e=abs(value)*w[j]/w[i]
        norm+=e
        biggest=max(biggest,(e,j))
    return dict(row=int(i),weighted_row_sum=str(norm),approx=float(norm),
                largest_column=int(biggest[1]),largest_contribution=float(biggest[0]))


def diagnostics(data):
    A=data['A']
    w=np.repeat(data['radii'],4)
    N=len(w)
    J=csc_matrix((data['J_data'],data['J_indices'],data['J_indptr']),shape=(N,N))
    norms=np.zeros(N)
    norm0=np.zeros(N)
    for start in range(0,N,48):
        stop=min(start+48,N)
        ids=np.arange(start,stop)
        R=(-J.T@A[start:stop].T).T
        R[np.arange(len(ids)),ids]+=1
        np.abs(R,out=R)
        norm0[ids]=R.sum(axis=1)
        norms[ids]=(R@w)/w[ids]
    i=int(norms.argmax())
    return dict(scope='Frozen trial Jacobian with two proxy burnt rows; operator diagnostic only',
                rows=N,arcs=(N//4)-1,left_radius=float(w[0]),right_radius=float(w[-1]),
                python=sys.version,numpy=np.__version__,scipy=scipy.__version__,spline_npz_sha256=match.PIN,
                sha256={key:digest(val) for key,val in data.items()},
                unweighted_defect=float(norm0.max()),binary64_weighted_defect=float(norms[i]),defect_row=i,
                witness=exact_row(A,J,w,i))


def run():
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true',help='replace frozen artifacts after recomputation')
    parser.add_argument('--replay',action='store_true',help='repeat both trial assemblies and all transposed solves')
    args=parser.parse_args()
    if args.write or args.replay:
        data=assemble()
    else:
        with np.load(ARCHIVE,allow_pickle=False) as archive:
            data=dict(archive)
    if args.write:
        data['A'].tofile(MATRIX)
        data['radii'].tofile(RADII)
        np.savez_compressed(ARCHIVE,**data)
    assert MATRIX.stat().st_size==2708*2708*8 and RADII.stat().st_size==677*8
    for k,path in [('A',MATRIX),('radii',RADII)]:
        assert sha256(path.read_bytes()).hexdigest()==digest(data[k])
    meta=diagnostics(data)
    if args.write:
        RESULT.write_text(json.dumps(meta,indent=2)+'\n',encoding='utf-8')
    else:
        stored=json.loads(RESULT.read_text())
        assert meta['sha256']==stored['sha256'] and meta['witness']==stored['witness']
    print(json.dumps({k:meta[k] for k in ['unweighted_defect','binary64_weighted_defect','defect_row']}),
          'exact-row approx',meta['witness']['approx'],flush=True)


if __name__=='__main__':
    run()
