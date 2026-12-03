"""Float sensitivity audit for residuals on 352 of the 676 quarter-unit arcs.

High precision uses the prescribed real calibration and exact corrected dyadics.
Only residuals on these arcs enter the linear solves; all output nodes are observed.
"""
import json
from pathlib import Path
from hashlib import sha256
import re
from fractions import Fraction
import round1_matching as match
import numpy as np
import mpmath as mp
from scipy.linalg import expm


def reference():
    g,q,nu,ef,ti,a=map(mp.mpf, (".2",".62",".05",".0623",".0664","2.5"))
    p=g*ef
    B=(1+g)*(1+p)
    def volume(z):
        return (B-mp.sqrt(B**2-g*(g+2)*(1+2*(1+g)*ef+2*q*(1-z))))/(g+2)
    def temp(z):
        v=volume(z)
        return v*(1+p-v)/g
    V,T=volume(0),temp(0)
    k=mp.quad(lambda z:mp.exp(a/(temp(z)-ti))/z,[mp.mpf(".5"),1])/10
    r=k*mp.exp(-a/(T-ti))
    J=mp.matrix([[(1-2*V+p)/nu,-g/nu,0,0],[V*(V-1-p)/nu,-V/nu,-V*q/nu,-V*q/nu],
                 [0,0,0,V**2/nu],[0,0,r,-V**2/nu]])
    return J,V,T,k,r,g,q,nu,ef,ti,a


def analytic_centers():
    src=(Path(__file__).parents[1]/"outputs/LeftArcNodes.lean").read_bytes()
    s=src.decode("utf-8")
    denom=int(re.search(r'den : ℤ := (\d+)',s)[1])
    nums=[list(map(int,m.split(','))) for m in re.findall(r'\(!\[[^\]]+\],!\[([^\]]+)\]\)',s)]
    assert len(nums)==353
    return [mp.matrix([mp.mpf(x)/denom for x in row]) for row in nums],sha256(src).hexdigest()


def integer_direction_audit():
    here=Path(__file__).resolve().parent
    coeff=json.loads((here/"round2b-burnt-coefficients.json").read_text(encoding="utf-8"))
    assert coeff["decimal_denominator"]=="1e29"
    scale=10**29
    J=[[tuple(map(int,entry)) for entry in row] for row in coeff["J"]]
    s=(here.parent/"outputs/LeftArcNodes.lean").read_text(encoding="utf-8")
    nodes=[list(map(int,m.split(','))) for m in re.findall(r'\(!\[[^\]]+\],!\[([^\]]+)\]\)',s)]
    assert len(nodes)==353
    def apply(vec):
        out=[]
        for row in J:
            products=[[a*b for a in val for b in x] for val,x in zip(row,vec)]
            out.append((sum(map(min,products)),sum(map(max,products))))
        return out
    ratios=[[],[]]
    for x in nodes[:-1]:
        size=max(map(abs,x))
        vec=[(z,z) for z in x]
        for power in range(1,3):
            vec=apply(vec)
            bound=max(abs(b) for entry in vec for b in entry)
            ratios[power-1].append(Fraction(bound,size*scale**power))
    out=[]
    for ratio,limit in zip(ratios,[1,Fraction(1,2)]):
        assert max(ratio)<=limit
        index=ratio.index(max(ratio))
        out.append(dict(upper_ratio=float(max(ratio)),index=index,x=-168+index/4,
                        exact=str(max(ratio))))
    return out


def high_precision(dps):
    with mp.workdps(dps):
        J,V,T,k,r,g,q,nu,ef,ti,a=reference()
        centers,h=analytic_centers()
        L=mp.expm(J/4)
        residual=np.array([[float(z) for z in L@x-y] for x,y in zip(centers,centers[1:])])
        # Integral of quadratic Taylor forcing along the linear solution.
        # The augmented linear system evolves (second variation/2, x tensor x).
        K=mp.matrix(20,20)
        for i in range(4):
            for j in range(4):
                K[i,j]=J[i,j]
                for k0 in range(4):
                    K[4+4*i+k0,4+4*j+k0]+=J[i,j]
                    K[4+4*k0+i,4+4*k0+j]+=J[i,j]
        K[0,4]=-1/nu
        K[1,4]=(mp.mpf("1.5")*V-1-g*ef)/nu
        K[1,5],K[1,6],K[1,7]=-1/nu,-q/nu,-q/nu
        K[2,7]=2*V/nu
        K[3,7],K[3,10]=-2*V/nu,r*a/(T-ti)**2
        G=mp.expm(K/4)[:4,4:]
        quad=np.array([[float(z) for z in G@mp.matrix([u*v for u in x for v in x])] for x in centers[:-1]])
        return residual,quad,h


def nonlinear_correction(centers, steps):
    """Propagate the correction itself, avoiding subtraction of two O(center) states."""
    a=match.model
    p=centers.copy()
    w=np.zeros_like(p)
    h=.25/steps
    gap=a.T-a.ti
    def slopes(pp,ww):
        u,e,z,j=(pp+ww).T
        species=(2*a.V+u)*u*j/a.nu
        rate_change=a.J[3,2]*np.expm1(a.a*e/(gap*(gap+e)))
        force=np.column_stack((-u*u/a.nu, u*((1.5*a.V-1-a.P)*u-e-a.q*(z+j)+u*u/2)/a.nu,
                               species,rate_change*z-species))
        return pp@a.J.T,ww@a.J.T+force
    for _ in range(steps):
        stages=[]
        for row in match.DOP853.A[:len(match.DOP853.B)]:
            pp,ww=p.copy(),w.copy()
            for coeff,(dp,dw) in zip(row,stages):
                if coeff:
                    pp+=h*coeff*dp
                    ww+=h*coeff*dw
            stages.append(slopes(pp,ww))
        for coeff,(dp,dw) in zip(match.DOP853.B,stages):
            if coeff:
                p+=h*coeff*dp
                w+=h*coeff*dw
    return w


def main():
    a=match.model
    grid=np.arange(-168.,1.125,.25)
    phase=np.flatnonzero(grid==0).item()
    nodes=np.empty((len(grid),4))
    spline=match.load_archive()
    nodes[:phase+1]=spline(1+grid[:phase+1]/200)[:,:4]
    nodes[phase+1:]=spline(grid[phase+1:])[:,4:]-a.base
    nodes[-1,2]=1-nodes[-1,3]
    left=match.boundary_rows()
    J,F,_=match.assemble(nodes,phase,.25,64,left,left@nodes[0],0.)
    delta=match.splu(J).solve(-F).reshape((-1,4))
    trial=nodes+delta
    trial[-1,2]=1-trial[-1,3]
    J,F1,jumps=match.assemble(trial,phase,.25,64,left,left@trial[0],0.)
    A=match.splu(J)
    P=np.stack([match.free_coordinates(e) for e in np.eye(4)],axis=1)
    left_half=.5*min((np.array([1e-31,1e-29])-abs(P@delta[0]))/abs(P).sum(axis=1))
    right_half=.5*(1e-15-max(abs(delta[-1,[0,1,3]])))
    size=np.abs(trial).max(axis=1)
    radius=np.maximum(left_half,np.minimum(1e-10,1e-6*size))
    radius[0],radius[-1]=left_half,right_half
    resid,quad,h=high_precision(72)
    resid2,quad2,_=high_precision(48)
    nonlinear=nonlinear_correction(trial[:352],64)
    nonlinear_coarse=nonlinear_correction(trial[:352],32)
    with mp.workdps(72):
        c,_=analytic_centers()
        assert np.array_equal(np.array([list(map(float,x)) for x in c]),trial[:353])
        cert=json.loads(Path(__file__).with_name("round2b-burnt-coefficients.json").read_text(encoding="utf-8"))
        M=mp.matrix(cert["M_numerators"])/int(cert["M_denominator"])
        mres=np.array([[float(z) for z in M@x-y] for x,y in zip(c,c[1:])])
    binary=trial[:352]@expm(a.J/4).T-trial[1:353]
    def contribution(vec):
        out=np.zeros(len(F1))
        out[2:2+4*352]=vec.ravel()
        sol=A.solve(out).reshape((-1,4))
        rel=np.abs(sol)/radius[:,None]
        i,j=np.unravel_index(np.argmax(rel),rel.shape)
        return dict(physical=float(np.abs(sol).max()),weighted=float(rel[i,j]),x=float(grid[i]),component=int(j))
    def localpeak(v):
        i,j=np.unravel_index(np.argmax(abs(v)),v.shape)
        return dict(size=float(abs(v[i,j])),x=float(grid[i]),component=int(j))
    error=np.column_stack([size[:352]/250000,4*3100*38**2*size[:352]**2,
                           size[:352],size[:352]**2])
    # Each column describes the independent box radius per component of each row.
    packed=np.repeat(error,4,axis=0)
    packed=np.column_stack((packed,abs(mres.ravel()),packed[:,2]*5.64e-13,packed[:,3]*49600))
    weighted=np.empty((len(F1),packed.shape[1]))
    for start in range(0,len(F1),48):
        ids=np.arange(start,min(start+48,len(F1)))
        eye=np.zeros((len(F1),len(ids)))
        eye[ids,np.arange(len(ids))]=1.
        inverse_rows=A.solve(eye,trans="T")[2:2+4*352].T
        weighted[ids]=abs(inverse_rows)@packed/np.repeat(radius,4)[ids,None]
    def worst(box):
        i=int(np.argmax(box))
        return dict(max=float(box[i]),x=float(grid[i//4]),component=i%4)
    result=dict(scope="352 input arcs, 2708 output coordinates, trial-point double LU, round2-redteam weights",
        source_sha256=h,raw_linear=localpeak(resid),quadratic_correction=localpeak(quad),
        linear_signed=contribution(resid),linear_and_quadratic_signed=contribution(resid+quad),
        reconstructed_full_nonlinear_signed=contribution(resid+nonlinear),
        full_vs_quadratic=localpeak(nonlinear-quad),
        full_step_refinement=localpeak(nonlinear_coarse-nonlinear),
        direct_dop853_signed=contribution(jumps[:352]),double_vs_mp=contribution(binary-resid),
        precision48_vs_72=localpeak(resid2-resid),quad_precision48_vs_72=localpeak(quad2-quad),
        uniform_box=worst(weighted[:,0]),quadratic_box=worst(weighted[:,1]),
        unit_relative_coefficient=worst(weighted[:,2]),unit_quadratic_coefficient=worst(weighted[:,3]),
        direction=integer_direction_audit(),directional_box_49600=worst(weighted[:,3]*49600),
        fixed_matrix_box=dict(component_abs_M_residual=worst(weighted[:,4]),
                              operator_radius_term=worst(weighted[:,5]),nonlinear_term=worst(weighted[:,6]),
                              total=worst(weighted[:,4:].sum(axis=1))))
    Path(__file__).with_suffix(".json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(result))
if __name__=="__main__":
    main()
