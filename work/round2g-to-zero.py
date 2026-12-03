"""Endpoint 0 audit from -64; compare polynomial boxes with direct nonlinear shooting."""
import json
from pathlib import Path
from fractions import Fraction as F

import round1_matching as match
import numpy as np
from scipy.sparse import csc_matrix

WORK=Path(__file__).resolve().parent
FIRST,STOP=416,672
with np.load(WORK/"round2d-frozen.npz") as f:
    trial=f["trial"]; radii=f["radii"]; A=f["A"]
    J=csc_matrix((f["J_data"],f["J_indices"],f["J_indptr"]),shape=A.shape)
raw_B=json.loads((WORK/"round2g-propagator.json").read_text(encoding="utf-8-sig"))
raw_M=json.loads((WORK/"round2b-burnt-coefficients.json").read_text())
B=[[F(int(z),int(raw_B["B_denominator"])) for z in row] for row in raw_B["B_numerators"]]
M=[[F(int(z),10**15) for z in row] for row in raw_M["M_numerators"]]
rel=lambda j:-168+j/4
c=trial[FIRST:STOP]; y=trial[FIRST+1:STOP+1]
w=radii[FIRST:STOP]; out_w=np.repeat(radii,4); size=np.max(abs(c),axis=1)
As=A[:,2+4*FIRST:2+4*STOP].reshape(2708,STOP-FIRST,4)
v=abs(As)/out_w[:,None,None]
qs=[[F(float(v)) for v in p] for p in c]
ys=[[F(float(v)) for v in p] for p in y]
norm=[max(map(abs,p)) for p in qs]
fix=[[sum(a*b for a,b in zip(row,p))+sum(a*u*v for a,(u,v) in zip(B[k],((u,v) for u in p for v in p)))-yy[k]
      for k,row in enumerate(M)] for p,yy in zip(qs,ys)]
efix=np.array(fix,float)
rows=np.repeat(np.arange(FIRST,STOP),4)
individual={
    "fixed_reference_only":(v*abs(efix)[None,:,:]).sum(2),
    "full_polynomial_box":(v*(abs(efix)+(564e-15*size+1e-3*size**2+40000*size**3)[:,None])).sum(2),
    "prior_derivative_box":v.sum(2)*(138000000000*w+9e-12)*w,
}
direct={}
for steps in (32,64,128):
    phi,vari=match.propagate(c,.25,steps)
    jumps=phi-y
    block=np.array([J[2+4*i:6+4*i,4*i:4*i+4].toarray() for i in range(FIRST,STOP)])
    diff=vari-block
    # Once 4 components are multiplied at the same node, the actual column
    # signs remain, before summation of every separate input coordinate.
    prod=np.einsum("qik,ikj->qij",As,diff)
    direct[steps]=dict(signed_center=float(np.max(abs(As.reshape(2708,-1)@jumps.ravel())/out_w)),
        abs_center=float(np.max((v*abs(jumps)).sum((1,2)))),
        jacobian_vs_stored=float(np.max((abs(prod)*w[:,None]/out_w[:,None,None]).sum((1,2)))),
        largest_unweighted_center=abs(jumps).max())

def exact_witness(q,stop,key):
    accum=F(0); wq=F(float(out_w[q]))
    for j in range(stop+1):
        wp=F(float(w[j])); n=norm[j]
        r1=F(564,10**15)*n+F(1,1000)*n**2+40000*n**3
        items={"fixed_reference_only":[abs(z) for z in fix[j]],
               "full_polynomial_box":[abs(z)+r1 for z in fix[j]],
               "prior_derivative_box":[(138000000000*wp+F(9,10**12))*wp]*4}[key]
        accum+=sum(abs(F(float(a)))*b for a,b in zip(As[q,j],items))
    return accum/wq

def entry(matrix,key):
    cumulative=np.cumsum(matrix,axis=1)
    costs=cumulative.max(axis=0)
    hit=int(np.flatnonzero(costs>1)[0])
    q=int(np.argmax(cumulative[:,hit]))
    nxt=int(np.argmax(cumulative[:,-1]))
    witness=exact_witness(q,hit,key)
    last=exact_witness(nxt,STOP-FIRST-1,key)
    assert witness>1
    return dict(first_budget_one=dict(arc=FIRST+hit,xi_end=rel(FIRST+hit+1),row=q,
         exact=str(witness),approx=float(witness)),final=dict(row=nxt,exact=str(last),approx=float(last)),
         previous_float_max=float(costs[hit-1]) if hit else 0.0)

report=dict(entrance_xi=rel(FIRST),final_xi=rel(STOP),arc_count=STOP-FIRST,
            diagnostics={k:entry(v,k) for k,v in individual.items()},direct=direct,
            final_inlet_norm=float(size[-1]),previous_small_box_outside=next((FIRST+i for i,s in enumerate(size) if s>1e-5),None))
print({k:(z["first_budget_one"]["arc"],z["first_budget_one"]["xi_end"],z["first_budget_one"]["approx"],z["final"]["approx"])
       for k,z in report["diagnostics"].items()}, direct)
(WORK/"round2g-to-zero.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
