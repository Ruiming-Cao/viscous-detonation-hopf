"""Independent integer comparison for 16 signed jump midpoints, assuming per-component 10^-20 enclosure."""
from pathlib import Path
from struct import unpack_from
from decimal import Decimal
from fractions import Fraction
import json,hashlib
w=Path(__file__).resolve().parent
A=(w/'round2d-A.f64le').read_bytes()
weights=(w/'round2d-radii.f64le').read_bytes()
r=json.loads((w/'round2q-four-diagnostic.json').read_text())['runs'][-1]
ms=[round(Decimal(a)*10**20) for a in r['center_residual']]
shift=[0]*12+[36600,40400,0,0]
def ticks(t):
    k=(t>>52)%2048
    n=t%(1<<52)
    return (1 if t<1<<63 else -1)*(n if k==0 else (n+(1<<52))<<(k-1))
rows=[]
for q in range(2708):
    coeff=[ticks(t) for t in unpack_from('<16Q',A,8*(q*2708+2690))]
    weight=ticks(unpack_from('<Q',weights,8*(q//4))[0])
    assert weight>0
    raw=sum(c*t for c,t in zip(coeff,ms))
    centered=raw-sum(c*t for c,t in zip(coeff,shift))
    rad=sum(map(abs,coeff))
    den=weight*10**20
    rows.append((Fraction(abs(raw)+rad,den),Fraction(abs(centered)+rad,den),q))
    assert (abs(centered)+rad)*1000 < 3*den
    if q==2705:
        assert (raw+rad)*100 < -117*den
report={'analytic_assumption':'Every actual raw jump differs by at most 1e-20 from the listed center digits * 1e-20.',
        'mid_digits':ms,'shift_digits':shift,'total_rows':len(rows),
        'frozen_matrix_sha256':hashlib.sha256(A).hexdigest(),'weights_sha256':hashlib.sha256(weights).hexdigest()}
for k,label in enumerate(['raw','corrected']):
    b,_,q=max(((line[k],line[1-k],line[2]) for line in rows))
    report[label]=dict(peak_row=q,bound_ratio=str(b),bound_decimal=str(Decimal(b.numerator)/Decimal(b.denominator)))
print(json.dumps(report,indent=2))
(w/'round2q-conditional-bounds.json').write_text(json.dumps(report,indent=2)+'\n')
