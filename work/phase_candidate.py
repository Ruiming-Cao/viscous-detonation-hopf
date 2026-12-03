"""Floating-point collocation for the frozen PDE's profile field, a=5/2.
The left half is centered at the exact equilibrium before discretization.
All numerical results in this script are candidate data.
"""
import json
from pathlib import Path
import numpy as np
from scipy.integrate import quad, solve_bvp
from scipy.linalg import eig

g, q, nu, ef, ti, a = 0.2, 0.62, 0.05, 0.0623, 0.0664, 2.5
P = g * ef

def vz(z):
    b = (1+g)*(1+P)
    return (b-np.sqrt(b*b-g*(g+2)*(1+2*(g+1)*ef+2*q*(1-z))))/(g+2)

def tz(z):
    return vz(z)*(1+P-vz(z))/g

def ignition(t):
    return np.exp(-a/np.maximum(t-ti, 1.e-10))

V, T = vz(0), tz(0)
base = np.array([V,T,0.,0.])
mark = (1+V)/2
k = quad(lambda z: 1/(ignition(tz(z))*z), .5, 1, epsabs=1.e-12, epsrel=2.e-14)[0]/10
J = np.array([[(1-2*V+P)/nu,-g/nu,0,0],
              [V*(V-1-P)/nu,-V/nu,-V*q/nu,-V*q/nu],
              [0,0,0,V**2/nu],[0,0,k*ignition(T),-V**2/nu]])
lam, left = eig(J,left=True,right=False)
left_negative = left[:,lam.real<0].real.T
rp = max(np.linalg.eigvals(J[2:,2:]).real)
rn = min(np.linalg.eigvals(J[2:,2:]).real)
gp = max(np.linalg.eigvals(J[:2,:2]).real)
gn = min(np.linalg.eigvals(J[:2,:2]).real)
m = J[2,3]
def field(y):
    v,e,z,j=y
    dv=-(v*(v-1)+g*(e-ef*v))/nu
    de=v*((v-1)**2/2-(e-ef)-P*(v-1)-q*(z+j-1))/nu
    dz=v*v*j/nu
    return np.vstack([dv,de,dz,k*ignition(e)*z-dz])

def centered(h):
    u,e,z,j=h
    dj=(2*V*u+u*u)*j/nu
    err=np.vstack([-u*u/nu,((1.5*V-1-P)*u*u-u*e-q*u*(z+j)+u**3/2)/nu,
                   dj,k*(ignition(T+e)-ignition(T))*z-dj])
    return J@h + err

def physical_seed(x):
    z=np.exp(np.minimum(x,0)*rp)
    fast=(1+np.tanh(6*x))/2
    v=vz(z)*(1-fast)+fast
    e=tz(z)*(1-fast)+ef*fast
    j=rp*z*nu/np.maximum(v,.1)**2*(1-fast)
    return np.vstack([v,e,z,j])

def bc(left_values,right_values):
    return np.r_[left_negative@left_values[:4],left_values[4:]-base-right_values[:4],
                 right_values[0]+V-mark,right_values[6]+right_values[7]-1]

def solve(L,R,tol,previous=None):
    if previous is None:
        t=np.unique(np.r_[np.linspace(0,1,220),1-np.geomspace(1.e-5,1,160),np.geomspace(1.e-5,1,100)])
        guess=np.vstack([physical_seed(L*(t-1))-base[:,None],physical_seed(R*t)])
    else:
        old,l0,r0=previous
        t=np.unique(np.r_[np.linspace(0,1,1+int(12*L)), 1-np.geomspace(1.e-4,1,160), np.geomspace(1.e-4,1,100)])
        t=t[np.r_[True,np.diff(t)>1.e-7]]
        t[-1]=1.
        xl=L*(t-1)
        h=old.sol(np.clip(1+xl/l0,0,1))[:4]*np.exp(rp*np.minimum(0,xl+l0))
        right=old.sol(np.minimum(1,R*t/r0))[4:].copy()
        guess=np.vstack([h,right])
    def rhs(t,y):
        return np.vstack([L*centered(y[:4]),R*field(y[4:])])
    sol=solve_bvp(rhs, bc, t, guess, tol=tol,bc_tol=min(tol,1e-13),max_nodes=40000)
    if not sol.success:
        raise RuntimeError((sol.message, sol.x.size, max(sol.rms_residuals)))
    return (sol,L,R)

def stats(record):
    sol,L,R=record
    l,r=sol.y[:,0],sol.y[:,-1]
    w=l[4:]
    h=l[:4]
    pg=(J[0,1]*h[1]-(gn-J[0,0])*h[0])/(J[0,1]*(gp-gn))
    pr=(m*h[3]-rn*h[2])/(1.e-6*m*(rp-rn))
    qr=r[4:]
    return dict(left_length=L,right_length=R,mesh_points=sol.x.size,max_rms=float(max(sol.rms_residuals)),
                boundary_residual=float(max(abs(bc(l,r)))),cutoff_free_coordinates=[pg,pr],
                phase_state=w.tolist(),phase_slope=float(field(w[:,None])[0,0]),
                right_state=qr.tolist(),right_tail_energy=float((qr[0]-1)**2+(qr[1]-ef)**2+qr[3]**2))

if __name__=="__main__":
    records=[]
    prev=None
    for L,R,tol in [(18,1.,1.e-5),(50,1.,1.e-7),(185,1.,5.e-7),(200,1.,1.e-7)]:
        prev=solve(L,R,tol,prev)
        records.append(stats(prev))
        print(json.dumps(records[-1]),flush=True)
    out=Path(__file__).resolve().parent
    sol,L,R=prev
    np.savez_compressed(out/"base-phase-collocation.npz",mesh=sol.x,coefficients=sol.sol.c,L=L,R=R)
    (out/"base-phase-candidate.json").write_text(json.dumps(dict(rate=k,marker=mark,rp=rp,records=records),indent=2))
