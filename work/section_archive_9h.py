from fractions import Fraction as Q
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
from archived_npy import read_array

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
with ZipFile(out / "HopfSpec-round09a-candidate.zip") as archive:
    data = archive.read("base-phase-collocation.npz")
assert sha256(data).hexdigest() == "d959402efea9d916cc038723447b48b287bd1041a75126af5f7e1a63d2c42018"
with ZipFile(BytesIO(data)) as stored:
    assert read_array(stored, "L", "<i8") == ((), (200,))
    assert read_array(stored, "R", "<f8") == ((), (1.0,))
    shape, mesh = read_array(stored, "mesh", "<f8")
    knots = list(map(Q.from_float, mesh))
    assert shape == (len(knots),)
    cs, coeff = read_array(stored, "coefficients", "<f8")
    assert cs == (4,len(knots)-1,8)
    t = Q(200 - 180, 200)
    eligible = [j for j in range(len(knots)-1) if knots[j] <= t < knots[j+1]]
    assert len(eligible) == 1
    cell = eligible[0]
    rows = [[Q.from_float(coeff[(k*cs[1]+cell)*cs[2]+i]) for i in range(4)] for k in range(4)]
    h = t - knots[cell]
    values = [((a*h+b)*h+c)*h+d for a,b,c,d in zip(*rows)]
    assert max(map(abs, values)) < Q(1,10**30)
    def rat(x):
        return f"({x.numerator}/{x.denominator})"
    declaration = "\n".join([
        "def sectionArchiveCell : ArcCubic :=",
        "  ⟨" + rat(knots[cell]) + "," + rat(knots[cell+1]) + ",",
        "   " + ",\n   ".join("![" + ",".join(map(rat,row)) + "]" for row in rows) + "⟩",
    ])
    print("Section archive cell", cell, "physical location -180, mesh coordinate", t)
    print("Rounded increments / 10^36:", [round(v*10**36) for v in values])
    file = out / "HopfSpec/HopfSpec/SectionArchive.lean"
    assert declaration in file.read_text(encoding="utf-8")
    print("Verified all sixteen coefficients, both knots and exact-rational size.")
