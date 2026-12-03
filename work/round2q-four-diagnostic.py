from pathlib import Path
from decimal import Decimal as D,getcontext
from struct import unpack_from,iter_unpack
from hashlib import sha256
import json,math

W=Path(__file__).resolve().parent
getcontext().prec=60
one=D(1); ti=D('.0664'); g=D('.2'); q=D('.62'); ef=D('.0623'); P=g*ef; a=D('2.5')
def vol(z):
    c=(one+g)*(one+P)
    return (c-(c*c-g*(g+2)*(1+2*(one+g)*ef+2*q*(one-z))).sqrt())/(g+2)
def temp(z):
    v=vol(z)
    return v*(1+P-v)/g
def calibration(n):
    total=D(0)
    for i in range(1,n+1):
        t=D(math.cos(math.pi*(i-.25)/(n+.5)))
        for _ in range(16):
            pm,p=one,t
            for j in range(2,n+1):pm,p=p,((2*j-1)*t*p-(j-1)*pm)/j
            dp=n*(t*p-pm)/(t*t-1)
            correction=p/dp
            t-=correction
            if abs(correction)<D('1e-55'):break
        z=(t+3)/4
        total+=2/((1-t*t)*dp*dp)*(a/(temp(z)-ti)).exp()/z
    return total/40
V=vol(0); T=temp(0); K=calibration(48)
assert abs(K-calibration(32))<D('1e-40')
e0=D('1.5')*V-1-P
A00=20*(1-2*V+P); A10=20*V*(V-1-P)
def product(x,y,n):
    return sum((x[i]*y[n-i] for i in range(n+1)),D(0))
def step(state,h,p):
    u,e,z,j=[[x] for x in state]
    invg=[]; burn=[]; uu=[]; v2=[]; en=[]
    for n in range(p):
        if n==0:
            gap=T-ti+e[0]
            invg.append(1/gap if gap>0 else D(0))
            burn.append((-a*invg[0]).exp() if gap>0 else D(0))
        else:
            invg.append(-invg[0]*sum((e[l]*invg[n-l] for l in range(1,n+1)),D(0)))
            burn.append(-a/n*sum((l*invg[l]*burn[n-l] for l in range(1,n+1)),D(0)))
        uu.append(product(u,u,n))
        v2.append(uu[n]+2*V*u[n]+(V*V if n==0 else 0))
        en.append(e0*u[n]-e[n]-q*(z[n]+j[n])+uu[n]/2)
        dz=20*product(v2,j,n)
        f=(A00*u[n]-4*e[n]-20*uu[n],
           A10*u[n]-20*V*(e[n]+q*(z[n]+j[n]))+20*product(u,en,n),
           dz,K*product(burn,z,n)-dz)
        for terms,value in zip((u,e,z,j),f):terms.append(h/(n+1)*value)
    return [sum(x) for x in (u,e,z,j)]
def data(name,n):
    return list(iter_unpack('<'+str(n)+'d',(W/name).read_bytes()))
c=[list(map(D.from_float,row)) for row in data('round2f-centers.f64le',4)]
jac=[list(map(D.from_float,row)) for row in data('round2f-blocks.f64le',16)]
weights=[D.from_float(r[0]) for r in data('round2d-radii.f64le',1)]
Afile=(W/'round2d-A.f64le').read_bytes()
A=[[D.from_float(t) for t in unpack_from('<16d',Afile,(i*2708+2+4*672)*8)] for i in range(2708)]
def simulate(n,p):
    eps=D('1e-18'); h=one/(4*n)
    centers=[]; matrices=[]; gaps=[]; phi0=None; tc=None; phase=None
    for i in range(672,676):
        source=c[i-352]
        def integrate(y,track=False):
            nonlocal tc,phase
            prevg=T-ti+y[1]; prevv=V+y[0]-(1+V)/2
            for s in range(n):
                yn=step(y,h,p)
                gap=T-ti+yn[1]; v=V+yn[0]-(1+V)/2
                if track:
                    def crossing(fun):
                        l=D(0);r=h
                        for _ in range(68):
                            m=(l+r)/2;ym=step(y,m,p)
                            if fun(ym)*fun(y)>0:l=m
                            else:r=m
                        return D(i-672)/4+s*h+(l+r)/2
                    if gap*prevg<0:tc=crossing(lambda a:T-ti+a[1])
                    if v*prevv<0:phase=crossing(lambda a:V+a[0]-(1+V)/2)
                y=yn;prevg=gap;prevv=v
            return y
        end=integrate(source,True)
        centers.extend([v-t for v,t in zip(end,c[i+1-352])])
        cols=[]
        for k in range(4):
            lo=source.copy();hi=source.copy();lo[k]-=eps;hi[k]+=eps
            rows=[(v-w)/(2*eps) for v,w in zip(integrate(hi),integrate(lo))]
            cols.append([v-jac[i-352][4*t+k] for t,v in enumerate(rows)])
        matrices.append(cols)
        gaps.append((T+source[1]-ti,T+end[1]-ti,V+source[0],V+end[0]))
    center_abs=[];center_signed=[];evar=[]
    for k,row in enumerate(A):
        w=weights[k//4]
        center_abs.append(sum(abs(x*d) for x,d in zip(row,centers))/w)
        center_signed.append(abs(sum(x*d for x,d in zip(row,centers)))/w)
        evar.append(sum(weights[672+i]*sum(abs(sum(row[4*i+j]*dr[j] for j in range(4))) for dr in cols) for i,cols in enumerate(matrices))/w)
    def peak(ds):
        i=max(range(2708),key=ds.__getitem__)
        return {'q':i,'value':str(ds[i])}
    return {'method':[n,p],'center_residual':list(map(str,centers)),
            'center_signed':peak(center_signed),'center_absolute':peak(center_abs),'derivative_center':peak(evar),
            'signed_derivative_error':[[[str(v) for v in col] for col in mat] for mat in matrices],
            'phase_time_from_0':str(phase),'temperature_crossing_xi':str(tc),'endpoint_gaps_volume':[[str(v) for v in row] for row in gaps]}
if __name__=='__main__':
    reports=[simulate(24,18),simulate(40,22)]
    record={'status':'uncertified point approximations; centered finite differences at archived centers only','rate':str(K),'V':str(V),'T':str(T),'runs':reports}
    (W/'round2q-four-diagnostic.json').write_text(json.dumps(record,indent=2)+'\n',encoding='utf8')
    for r in reports:
        print({k:r[k] for k in ['method','center_signed','center_absolute','derivative_center','phase_time_from_0','temperature_crossing_xi']})
