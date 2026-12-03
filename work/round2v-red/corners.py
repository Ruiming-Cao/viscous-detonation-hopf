"""Each segment's corner may be selected independently in the 16 input coordinates."""
from pathlib import Path
from decimal import Decimal as D
from struct import iter_unpack,unpack_from
import json
h=Path(__file__).resolve().parent
w=h.parent
weights=[x for x, in iter_unpack('<d',(w/'round2d-radii.f64le').read_bytes())]
A=(w/'round2d-A.f64le').read_bytes()
B=list(iter_unpack('<16d',(w/'round2f-blocks.f64le').read_bytes()))[320:324]
out={}
for n in [512,1024,2048,4096,8192]:
    errs=[[None]*17 for j in range(4)]
    for line in (h/f'corners{n}.txt').read_text().splitlines():
        s,c,*v=line.split();j=int(s)
        errs[j][int(c)+1]=[float(D(x)-D.from_float(b)) for x,b in zip(v,B[j])]
    assert all(len(m)==16 for arc in errs for m in arc)
    peaks=[]
    for q in range(2708):
        a=unpack_from('<16d',A,(q*2708+2690)*8)
        local=[]
        for j,E in enumerate(errs):
            cErr=[weights[672+j]/weights[q//4]*sum(abs(sum(a[4*j+k]*m[4*k+l] for k in range(4)))
                     for l in range(4)) for m in E]
            choice=max(range(17),key=cErr.__getitem__)
            local.append((cErr[choice],choice-1,cErr[0]))
        peaks.append((sum(t[0] for t in local),q,local))
    score,q,choices=max(peaks)
    out[n]=dict(point_estimate=max(sum(t[2] for t in a[2]) for a in peaks),
       max_corner_or_center=score,q=q,corner_masks_by_arc=[t[1] for t in choices],
       individual_arc_contributions=[t[0] for t in choices],
       max_sample_entry_by_arc=[max(abs(x) for m in E for x in m) for E in errs])
out['status']='Long-double RK4 diagnostic only, no interval control or assertion for continuous boxes.'
(h/'corners.json').write_text(json.dumps(out,indent=2)+'\n')
print(out)
