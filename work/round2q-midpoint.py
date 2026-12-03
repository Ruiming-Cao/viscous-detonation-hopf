"""Independent numerical cross-check; no interval or Lean certificate is produced."""
from decimal import Decimal as D, getcontext
from pathlib import Path
import json
from struct import iter_unpack, unpack_from

W = Path(__file__).resolve().parent
getcontext().prec = 60
g, ef, heat, ti = map(D, (".2",".0623",".62",".0664"))
C = (1+g)*(1+g*ef)
def volume(z):
    return (C-(C*C-g*(g+2)*(1+2*(1+g)*ef+2*heat*(1-z))).sqrt())/(g+2)
def integrand(x):
    v = volume(x)
    temp = v*(1+g*ef-v)/g
    return (D("2.5")/(temp-ti)).exp()/x
def calibration():
    start, end = D("0.5"), D(1)
    h = end-start
    prev = [h*(integrand(start)+integrand(end))/2]
    for n in range(1,13):
        h /= 2
        new = [prev[0]/2+h*sum(integrand(start+(2*j+1)*h) for j in range(2**(n-1)))]
        for k in range(1,n+1):
            new.append(new[-1]+(new[-1]-prev[k-1])/(4**k-1))
        prev = new
    return prev[-1]/10
rate = calibration()
v0 = volume(0)
burnt = [v0, v0*(1+g*ef-v0)/g, D(0), D(0)]
def field(x):
    v,e,z,j = x
    mom = -(v*(v-1)+g*(e-ef*v))
    energy = (v-1)**2/2-(e-ef)-g*ef*(v-1)-heat*(z+j-1)
    dz = 20*v*v*j
    reaction = (-D("2.5")/(e-ti)).exp() if e>ti else D(0)
    return (20*mom, 20*v*energy, dz, rate*reaction*z-dz)
def extrapolate(x, h, levels):
    # Modified midpoint with even subdivisions, extrapolated to zero squared step.
    prev = []
    for m in range(1,levels+1):
        step = h/(2*m)
        a = x
        b = [s+step*f for s,f in zip(a,field(a))]
        for _ in range(1,2*m):
            a,b = b,[s+2*step*f for s,f in zip(a,field(b))]
        row = [[(s+t+step*f)/2 for s,t,f in zip(a,b,field(b))]]
        for k in range(1,m):
            ratio = (D(m)/(m-k))**2-1
            row.append([s+(s-t)/ratio for s,t in zip(row[-1],prev[k-1])])
        prev = row
    return prev[-1]
def records(name, n):
    return [list(map(D.from_float, r)) for r in iter_unpack("<"+str(n)+"d",(W/name).read_bytes())]
def simulate(n, levels, centers, matrix, weights):
    jumps = []
    for i in range(320,324):
        x = [s+t for s,t in zip(burnt,centers[i])]
        for _ in range(n):
            x = extrapolate(x,D(1)/(4*n),levels)
        jumps.extend(s-t-b for s,t,b in zip(x,centers[i+1],burnt))
    translated = jumps.copy()
    translated[12] -= D(366)/10**18
    translated[13] -= D(404)/10**18
    def action(residual):
        rows = [sum(a*j for a,j in zip(row,residual))/weights[q//4][0] for q,row in enumerate(matrix)]
        idx = max(range(len(rows)),key=lambda i: abs(rows[i]))
        return {"max_row":idx,"max_abs":str(abs(rows[idx])),"row2705":str(rows[2705])}
    return {"macro_steps":n,"levels":levels,"original":action(jumps),"translated":action(translated)}
if __name__ == "__main__":
    centers = records("round2f-centers.f64le",4)
    weights = records("round2d-radii.f64le",1)
    raw = (W/"round2d-A.f64le").read_bytes()
    matrix = [list(map(D.from_float,unpack_from("<16d",raw,8*(q*2708+2690)))) for q in range(2708)]
    runs = [simulate(n,m,centers,matrix,weights) for n,m in ((8,12),(16,14))]
    out = {"scope":"Numerical midpoint extrapolation on archived centers", "rate":str(rate), "runs":runs}
    (W/"round2q-midpoint.json").write_text(json.dumps(out,indent=2)+"\n",encoding="utf8")
    print(json.dumps(runs))
