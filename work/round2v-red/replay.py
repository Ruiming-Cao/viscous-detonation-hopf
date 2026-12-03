"""Exact arithmetic on frozen numbers; point derivatives come from an earlier finite-difference run."""
from pathlib import Path
from fractions import Fraction as F
from struct import iter_unpack,unpack_from
from hashlib import sha256
import json

here=Path(__file__).resolve().parent
w=here.parent
freeze=json.loads((w/'round2d-freeze.json').read_bytes())['sha256']
raw=(w/'round2d-A.f64le').read_bytes()
rawW=(w/'round2d-radii.f64le').read_bytes()
assert sha256(raw).hexdigest()==freeze['A'] and sha256(rawW).hexdigest()==freeze['radii']
weights=[F(x) for x, in iter_unpack('<d',rawW)]
diag=json.loads((w/'round2q-four-diagnostic.json').read_bytes())['runs'][-1]
e=[[[F(v) for v in col] for col in mat] for mat in diag['signed_derivative_error']]
rows=[]
for q in range(2708):
    A=[F(x) for x in unpack_from('<16d',raw,8*(2708*q+2690))]
    coef=[abs(a)*weights[672+i//4]/weights[q//4] for i,a in enumerate(A)]
    perArc=[4*sum(coef[4*j:4*j+4]) for j in range(4)]
    point=sum(weights[672+j]/weights[q//4]*abs(sum(A[4*j+k]*e[j][l][k] for k in range(4)))
              for j in range(4) for l in range(4))
    rows.append((sum(perArc),perArc,point))
i=max(range(2708),key=lambda q:rows[q][0])
p=max(range(2708),key=lambda q:rows[q][2])
bd=F("0.10992797892")
v=dict(row=i,gain_exact=str(rows[i][0]),gain=float(rows[i][0]),uniform_entry_threshold=float(bd/rows[i][0]),
       row_sum_tolerance=float(4*bd/rows[i][0]), diagnostic_center_row=p,diagnostic_center=float(rows[p][2]),
       maximum_point_entry=max(float(abs(x)) for m in e for c in m for x in c),
       max_gain_by_block=[max(float(x[1][k]) for x in rows) for k in range(4)],
       inlet_radii=[float(t) for t in weights[672:676]],
       largest_gain_row_block_gain=[float(x) for x in rows[i][1]])
(here/'replay.json').write_text(json.dumps(v,indent=2)+'\n',encoding='utf8')
print(v)

eps=[F(5,10**4),F(8,10**5),F(22,10**9),F(22,10**9)]
joint=[sum(a*b for a,b in zip(g,eps)) for _,g,_ in rows]
q=max(range(len(joint)),key=joint.__getitem__)
same_row=dict(exact=str(joint[q]),weighted_max=float(joint[q]),q=q,
              individual=[float(a*b) for a,b in zip(rows[q][1],eps)],candidates=[])
for j in range(2):
    critical,room=min(((i,(bd-joint[i])/d[1][j]+eps[j]) for i,d in enumerate(rows) if d[1][j]),
                      key=lambda pair:pair[1])
    same_row['candidates'].append(dict(segment=672+j,row=critical,max_if_other_fixed=float(room)))
(here/'joint-budget.json').write_text(json.dumps(same_row,indent=2)+'\n',encoding='utf8')
