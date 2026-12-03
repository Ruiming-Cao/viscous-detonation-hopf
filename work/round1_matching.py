"""Floating-point full-node shooting diagnostic, without certified interval flows.

Unknowns are independent centered physical states (v-V,e-T,z,j) at all
nodes. Residual rows are two linear burnt constraints, all forward jumps,
the marker at zero, and the cold endpoint constraint. All rows unweighted.
"""
from hashlib import sha256
from fractions import Fraction
from decimal import Decimal, localcontext
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import json
import os

os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["MKL_NUM_THREADS"] = "1"
os.environ["OMP_NUM_THREADS"] = "1"

import numpy as np
from scipy.integrate import DOP853
from scipy.interpolate import PPoly
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import splu
import phase_candidate as model

WORK = Path(__file__).resolve().parent
PIN = "d959402efea9d916cc038723447b48b287bd1041a75126af5f7e1a63d2c42018"


def load_archive():
    with ZipFile(WORK.parent/"outputs/HopfSpec-round09a-candidate.zip") as archive:
        raw = archive.read("base-phase-collocation.npz")
    assert sha256(raw).hexdigest() == PIN
    with np.load(BytesIO(raw)) as data:
        assert data["L"] == 200 and data["R"] == 1
        return PPoly(data["coefficients"], data["mesh"], extrapolate=False)


def raw_marker_diagnostic(spline):
    # Left branch at normalized time 1 uses the last cubic in centered coordinates.
    gap = Fraction(1)-Fraction.from_float(spline.x[-2])
    a,b,c,d = map(Fraction.from_float,spline.c[:,-1,0])
    q = ((a*gap+b)*gap+c)*gap+d
    with localcontext() as ctx:
        ctx.prec = 80
        g,ef,heat = map(Decimal,("0.2","0.0623","0.62"))
        B=(1+g)*(1+g*ef)
        V=(B-(B*B-g*(2+g)*(1+2*(1+g)*ef+2*heat)).sqrt())/(g+2)
        return float((V-1)/2+Decimal(q.numerator)/Decimal(q.denominator))


def free_coordinates(h):
    return np.array([(model.J[0,1]*h[1]-(model.gn-model.J[0,0])*h[0])
                     /(model.J[0,1]*(model.gp-model.gn)),
                     (model.m*h[3]-model.rn*h[2])/(1.e-6*model.m*(model.rp-model.rn))])


def boundary_rows():
    # Row sign and order fixed by the eigenvalues and largest-magnitude component.
    from scipy.linalg import eig
    eigenvalues, left = eig(model.J, left=True, right=False)
    selected = np.where(eigenvalues.real<0)[0]
    rows = left[:,selected[np.argsort(eigenvalues[selected].real)]].real.T.copy()
    for row in rows:
        row *= np.sign(row[np.argmax(np.abs(row))])/np.linalg.norm(row)
    return rows


def drift_and_jacobian(y):
    u, e, z, j = y.T
    v = model.V+u
    gap = model.T+e-model.ti
    rate = model.k*model.ignition(model.T+e)
    drate = np.zeros_like(gap)
    active = gap>1e-10
    drate[active] = rate[active]*model.a/gap[active]**2
    jac = np.broadcast_to(model.J,(len(y),4,4)).copy()
    C = 1.5*model.V-1-model.P
    jac[:,0,0] -= 2*u/model.nu
    jac[:,1,0] += (2*C*u-e-model.q*(z+j)+1.5*u*u)/model.nu
    jac[:,1,1] -= u/model.nu
    jac[:,1,2:4] -= (model.q*u/model.nu)[:,None]
    jac[:,2,0] = 2*v*j/model.nu
    jac[:,2,3] = v*v/model.nu
    jac[:,3,0] = -jac[:,2,0]
    jac[:,3,1] = drate*z
    jac[:,3,2] = rate
    jac[:,3,3] = -jac[:,2,3]
    return model.centered(y.T).T, jac


def propagate(states, width, steps):
    y = states.copy()
    vari = np.broadcast_to(np.eye(4),(len(y),4,4)).copy()
    h = width/steps
    for _ in range(steps):
        stages = []
        for stage in range(len(DOP853.B)):
            ys, vs = y.copy(), vari.copy()
            for c, (dy,dv) in zip(DOP853.A[stage,:stage],stages):
                if c:
                    ys += (h*c)*dy
                    vs += (h*c)*dv
            dy, jac = drift_and_jacobian(ys)
            stages.append((dy,jac@vs))
        for c,(dy,dv) in zip(DOP853.B,stages):
            if c:
                y += (h*c)*dy
                vari += (h*c)*dv
    return y, vari


def assemble(nodes, phase, width, steps, left, preserved_left_residual, cold_residual):
    final, vari = propagate(nodes[:-1],width,steps)
    jumps = final - nodes[1:]
    residual = np.r_[preserved_left_residual, jumps.ravel(),
                     nodes[phase,0]-(model.mark-model.V), cold_residual]
    rows, cols, values = [], [], []
    def add(r,c,block):
        i,j = np.nonzero(block)
        rows.extend(r+i); cols.extend(c+j); values.extend(block[i,j])
    add(0,0,left)
    for k, jac in enumerate(vari):
        add(2+4*k,4*k,jac)
        add(2+4*k,4*(k+1),-np.eye(4))
    add(len(residual)-2,4*phase,np.array([[1.,0.,0.,0.]]))
    add(len(residual)-1,4*(len(nodes)-1),np.array([[0.,0.,1.,1.]]))
    mat = coo_matrix((values,(rows,cols)),shape=(nodes.size,nodes.size)).tocsc()
    return mat,residual,jumps


def audit_inverse(lu, J, J1):
    # Solve J.T y = e_i to obtain row i of the numerical left inverse.
    size = J.shape[0]
    maxnorm, defect, trial_defect, worst = 0.,0.,0.,0
    for start in range(0,size,48):
        ids = np.arange(start,min(size,start+48))
        rhs = np.zeros((size,len(ids)))
        rhs[ids,np.arange(len(ids))]=1.
        rowsT = lu.solve(rhs,trans="T")
        sums = np.abs(rowsT).sum(axis=0)
        if sums.max()>maxnorm:
            worst,maxnorm=int(ids[sums.argmax()]),float(sums.max())
        defect = max(defect,float(np.abs(rhs-J.T@rowsT).sum(axis=0).max()))
        trial_defect = max(trial_defect,float(np.abs(rhs-J1.T@rowsT).sum(axis=0).max()))
    return maxnorm,defect,trial_defect,worst


def run(spline, width):
    x = np.arange(-168.,1.+width/2,width)
    phase = np.flatnonzero(x==0).item()
    nodes = np.empty((len(x),4))
    nodes[:phase+1] = spline(1+x[:phase+1]/200)[:,:4]
    nodes[phase+1:] = spline(x[phase+1:])[:,4:]-model.base
    left = boundary_rows()
    # Keep raw archived left center, so its linear-tail residual is visible.
    left_residual = left@nodes[0]
    # Project z alone at the cold end. Its mathematical row residual is zero by construction.
    nodes[-1,2] = 1-nodes[-1,3]
    steps = round(width*64)
    J0,F0,_ = assemble(nodes,phase,width,steps,left,left_residual,0.)
    Jmid,Fmid,_ = assemble(nodes,phase,width,steps*2,left,left_residual,0.)
    J,F,jumps = assemble(nodes,phase,width,steps*4,left,left_residual,0.)
    lu = splu(J)
    delta = lu.solve(-F)
    coarse = splu(J0).solve(-F0)
    middle = splu(Jmid).solve(-Fmid)
    trial=nodes+delta.reshape((-1,4))
    trial[-1,2]=1.-trial[-1,3]
    J1,F1,_=assemble(trial,phase,width,steps*4,left,left@trial[0],0.)
    inv,defect,trial_defect,worst = audit_inverse(lu,J,J1)
    k,row=np.unravel_index(np.argmax(np.abs(jumps)),jumps.shape)
    dl = free_coordinates(delta[:4])
    dr = delta[-4:][[0,1,3]]
    return dict(width=width,segments=len(x)-1,dimension=J.shape[0],steps_per_segment=[steps,2*steps,4*steps],
                state_norm="unweighted physical increments, infinity",raw_left_linear_bc=left_residual.tolist(),
                label_center=free_coordinates(nodes[0]).tolist(),right_free_delta=dr.tolist(),
                left_free_delta=dl.tolist(),physical_left_delta=delta[:4].tolist(),
                max_abs_right_correction_over_9r_radius=float(np.abs(dr).max()/1e-15),
                max_abs_left_correction_over_9s_radius=float(np.abs(dl).max()/1e-31),
                binary64_marker_residual=float(F[-2]),projected_cold_constraint_residual=0.,
                max_jump=float(np.abs(jumps[k,row])),
                peak_segment=[float(x[k]),float(x[k+1])],peak_component=int(row),
                norm_F=float(np.abs(F).max()),norm_A_F=float(np.abs(delta).max()),norm_A=inv,
                norm_I_minus_AJ=defect,largest_inverse_row_x=float(x[worst//4]),
                norm_J=float(np.asarray(abs(J).sum(axis=1)).max()),
                trial_norm_F=float(np.abs(F1).max()),trial_norm_A_F=float(np.abs(lu.solve(F1)).max()),
                trial_norm_I_minus_AJ1=trial_defect,
                refinement_F_changes=[float(np.abs(Fmid-F0).max()),float(np.abs(F-Fmid).max())],
                refinement_J_changes=[float(np.asarray(abs(Jmid-J0).sum(axis=1)).max()),
                                      float(np.asarray(abs(J-Jmid).sum(axis=1)).max())],
                refinement_delta_changes=[float(np.abs(coarse-middle).max()),float(np.abs(delta-middle).max())],
                left_free_slow_correction_coarse_mid_fine=[float(free_coordinates(v[:4])[1]) for v in (coarse,middle,delta)])


if __name__=="__main__":
    spline=load_archive()
    last_width = Fraction(1)-Fraction.from_float(spline.x[-2])
    vals=[]
    for component in (6,7):
        coeff=[Fraction.from_float(c) for c in spline.c[:,-1,component]]
        vals.append(((coeff[0]*last_width+coeff[1])*last_width+coeff[2])*last_width+coeff[3])
    raw_cold=sum(vals)-1
    results=[]
    for width in (1.,.5,.25):
        results.append(run(spline,width))
        print(json.dumps(results[-1]),flush=True)
    (WORK/"round1-matching.json").write_text(json.dumps(dict(npz_sha256=PIN,
        raw_cold_residual_fraction=str(raw_cold),raw_cold_residual=float(raw_cold),
        high_precision_archived_marker_residual=raw_marker_diagnostic(spline),
        phase_node="left archived branch", scipy=__import__("scipy").__version__,
        numpy=np.__version__,results=results),indent=2)+"\n")
