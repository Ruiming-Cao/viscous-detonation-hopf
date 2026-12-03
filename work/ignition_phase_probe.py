"""Numerical hot-side shooting diagnostic for choosing the next Lean parameter box."""
import json
from decimal import Decimal
from math import exp, log
from pathlib import Path


def advance(state, step, rate):
    def slope(y):
        x, e, j, loss = y
        src = rate*exp(-2.5/(e-.0041))*(1+loss-j) if e>.0041 else 0.
        return (20*(.98754+x)*x+4*e, 20*(1+x)*(e+.01246*x-x*x/2+.62*loss),
                20*(1+x)**2*j-src, -src)
    def trial(mult, deriv):
        return tuple(x+step*mult*d for x,d in zip(state, deriv))
    a = slope(state)
    b = slope(trial(.5, a))
    c = slope(trial(.5, b))
    d = slope(trial(1., c))
    return tuple(x+step*(f+2*g+2*h+k)/6 for x,f,g,h,k in zip(state,a,b,c,d))


def first_level(state, step, rate, target, index, duration):
    t = 0.
    for _ in range(int(duration/abs(step))+1):
        nxt = advance(state, step, rate)
        if (state[index]-target)*(nxt[index]-target) <= 0:
            lo, hi = 0., 1.
            for _ in range(42):
                mid = (lo+hi)/2
                if (advance(state, mid*step, rate)[index]-target)*(state[index]-target)>0:
                    lo = mid
                else:
                    hi = mid
            frac = (lo+hi)/2
            return t+frac*step, advance(state, frac*step, rate)
        state, t = nxt, t+step
    raise ValueError("No crossing on this interval")


if __name__=="__main__":
    data=json.loads(Path(__file__).with_name("base-phase-candidate.json").read_text(), parse_float=Decimal)
    rate, marker = float(data["rate"]), float(data["marker"]-1)
    v,e,_,j=data["records"][-1]["right_state"]
    old=(float(v-1),float(e-Decimal(".0623")),float(j),0.)
    _, anchor=first_level(old,-.00002,rate,3.7e-10,2,.002)
    candidate=(round(anchor[0],15),round(anchor[1],15),3.7e-10,0.)
    for label,b in (("archive-derived",candidate),("original box centre",(-88e-10,23e-10,3.7e-10,0.))):
        for h in (.0002,.0001):
            t,y=first_level(b,h,rate,marker,0,1.06)
            print(f"{label}: cv={b[0]:.15g}, ce={b[1]:.15g}, h={h}, reverse distance={t:.9f}, "
                  f"energy={.0623+y[1]:.9f}, species={1+y[3]-y[2]:.9f}, flux={y[2]:.9f}")
