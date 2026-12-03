from fractions import Fraction as Q
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import numpy as np

work = Path(__file__).resolve().parent
project = work.parent / "outputs/HopfSpec/HopfSpec"
with ZipFile(work.parent / "outputs/HopfSpec-round09a-candidate.zip") as z:
    raw = z.read("base-phase-collocation.npz")
assert sha256(raw).hexdigest() == "d959402efea9d916cc038723447b48b287bd1041a75126af5f7e1a63d2c42018"
with np.load(BytesIO(raw)) as data:
    assert data["L"] == 200
    knots = list(map(Q.from_float, data["mesh"]))
    coeff = data["coefficients"].copy()
lo, hi = Q(18,200), Q(19,200)
cells = [j for j in range(len(knots)-1) if knots[j] <= hi and lo <= knots[j+1]]
assert cells == list(range(cells[0],cells[-1]+1))
rows = [[[Q.from_float(v) for v in row[:4]] for row in coeff[:,i]] for i in cells]
idx = cells[-1]
delta = hi - knots[idx]
endpoint = [round((((a*delta+b)*delta+c)*delta+d)*10**36) for a,b,c,d in zip(*rows[-1])]
print("Cells:", cells, "right center:", endpoint)
print("width", max(float(knots[i+1]-knots[i]) for i in cells),
      "abs maxima", [max(abs(float(v)) for rr in rows for v in rr[j]) for j in range(4)])
left = [Q(i,10**36) for i in [-5551,-13298,22635,7374]]
slope = [Q(v,10**36)-l for v,l in zip(endpoint,left)]
caps = []
def rat(q):
    return f"({q.numerator}/{q.denominator})"
def vec(v):
    return "![" + ",".join(map(rat,v)) + "]"
entries = []
for j,rr in zip(cells,rows):
    h = knots[j+1]-knots[j]
    for i,(a,b,c,d) in enumerate(zip(*rr)):
        cap = ((abs(a)*h+abs(b))*h+abs(c-200*slope[i]))*h+abs(d-left[i]-(200*knots[j]-18)*slope[i])
        caps.append(cap)
    entries.append("  ⟨" + ", ".join([rat(knots[j]), rat(knots[j+1]), *map(vec,rr)]) + "⟩")
print("largest chord enclosure", float(max(caps)))
assert max(caps) <= Q(1,10**33)
table = "def archivedArc : List ArcCubic := [\n" + ",\n".join(entries) + "]"
src = project / "CandidateArc.lean"
original = src.read_text(encoding="utf-8")
if "-- ARCHIVE_CELLS" in original:
    src.write_text(original.replace("-- ARCHIVE_CELLS",table),encoding="utf-8")
else:
    assert table in original
print("Verified exact knots and 208 rational coefficients from the archived NPZ.")
