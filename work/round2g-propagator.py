"""Generate an approximate bilinear normal form and expand its endpoint exactly."""

from pathlib import Path
import json
from fractions import Fraction as F

root = Path(__file__).resolve().parents[1]
work = root / "work"
data = json.loads((work / "round2b-burnt-coefficients.json").read_text("utf8"))
md = int(data["M_denominator"])
M = [list(map(int, row)) for row in data["M_numerators"]]
jd = 10**15
J = [[round(F((int(lo)+int(hi))*jd, 2*10**29)) for lo,hi in row] for row in data["J"]]
qd = jd
v = F("0.256021309485055003498814297118")
q = [[0]*16 for _ in range(4)]
q[0][0] = -20*qd
q[1][0] = round(20*(F("1.5")*v-1-F("0.01246"))*qd)
q[1][1] = -20*qd
q[1][2] = q[1][3] = -124*qd//10
q[2][3] = round(40*v*qd)
q[3][3] = -q[2][3]
q[3][6] = 1740163059514924

# For each ordered pair of inputs, solve P(Ju,v)+P(u,Jv)-JP(u,v)=Q(u,v).
C = [[F(0)]*65 for _ in range(64)]
for r in range(4):
    for i in range(4):
        for j in range(4):
            e = 16*r+4*i+j
            C[e][64] = F(q[r][4*i+j],qd)
            for l in range(4):
                C[e][16*r+4*l+j] += F(J[l][i],jd)
                C[e][16*r+4*i+l] += F(J[l][j],jd)
                C[e][16*l+4*i+j] -= F(J[r][l],jd)
for l in range(64):
    i = next(i for i in range(l,64) if C[i][l])
    C[i],C[l] = C[l],C[i]
    C[l] = [z/C[l][l] for z in C[l]]
    for i in range(64):
        if i != l and C[i][l]:
            C[i] = [a-C[i][l]*b for a,b in zip(C[i],C[l])]
p = [row[64] for row in C]
pd = 10**14
P = [[round(pd*p[16*r+k]) for k in range(16)] for r in range(4)]
bd = pd*md**2
B = [[sum(P[r][4*a+b]*M[a][i]*M[b][j] for a in range(4) for b in range(4))
      - md*sum(M[r][l]*P[l][4*i+j] for l in range(4))
      for i in range(4) for j in range(4)] for r in range(4)]
H = [[sum(P[r][4*l+j]*J[l][i]+P[r][4*i+l]*J[l][j]-J[r][l]*P[l][4*i+j] for l in range(4))
      - pd*q[r][4*i+j] for i in range(4) for j in range(4)] for r in range(4)]
norm = lambda m: max(sum(map(abs,row)) for row in m)
report = dict(P_numerators=P,P_denominator=pd,B_numerators=B,B_denominator=bd,
               J_numerators=J,J_denominator=jd,Q_numerators=q,Q_denominator=qd,
               P_max_abs_row_sum_num=norm(P),homological_max_abs_row_sum_num=norm(H),
               homological_denominator=pd*jd)
(work/'round2g-propagator.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf8')
def matrix(name, data):
    rows = ";\n  ".join(",".join(map(str,row)) for row in data)
    return f"def {name} : Matrix (Fin {len(data)}) (Fin {len(data[0])}) ℤ :=\n  !![{rows}]\n"

table = "import Mathlib.Data.Matrix.Notation\n\nnamespace HopfSpec.QuadraticTable\n"
for name, array in [("pInt",P),("bInt",B),("jInt",J),("qInt",q)]:
    table += "\n"+matrix(name,array)
(root / "outputs/QuadraticTableData.lean").write_text(table+"end HopfSpec.QuadraticTable\n",encoding="utf8")
print(f"P norm {norm(P)/pd:.10g}, rational homological residual {norm(H)/(pd*jd):.10g}")
