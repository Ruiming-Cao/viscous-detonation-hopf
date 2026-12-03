from fractions import Fraction as Q
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import numpy as np

work = Path(__file__).resolve().parent
with ZipFile(work.parent / "outputs/HopfSpec-round09a-candidate.zip") as z:
    raw = z.read("base-phase-collocation.npz")
assert sha256(raw).hexdigest() == "d959402efea9d916cc038723447b48b287bd1041a75126af5f7e1a63d2c42018"
with np.load(BytesIO(raw)) as data:
    knots = list(map(Q.from_float, data["mesh"]))
    assert data["L"] == 200 and data["R"] == 1
    for s in [-183, -182]:
        t = Q(200+s, 200)
        cell = next(i for i in range(len(knots)-1) if knots[i] <= t < knots[i+1])
        co = [[Q.from_float(v) for v in row[:4]] for row in data["coefficients"][:,cell]]
        h = t-knots[cell]
        val = [((a*h+b)*h+c)*h+d for a,b,c,d in zip(*co)]
        rnd = [round(x*10**36) for x in val]
        assert all(abs(x-Q(k,10**36)) <= Q(1,2*10**36) for x,k in zip(val,rnd))
        print(s, "cell", cell, "rounded / 10^36", rnd)
        if s == -182:
            def dy(x):
                assert x.denominator & (x.denominator-1) == 0
                return f"{x.numerator}/2^{x.denominator.bit_length()-1}"
            print("knots", dy(knots[cell]), dy(knots[cell+1]))
            source = (work.parent / "outputs/HopfSpec/HopfSpec/NodeCandidate.lean").read_text(encoding="utf-8")
            assert "let s := t-" + dy(knots[cell]) in source
            assert "Icc (" + dy(knots[cell]) + ") (" + dy(knots[cell+1]) + ")" in source
            assert "![" + ",".join(map(str, rnd)) + "] / (fun _ => 10^36)" in source
            for name, row in zip("abcd", co):
                vector = "![" + ",".join(map(dy, row)) + "]"
                assert f"let {name} : ProfilePoint := {vector}" in source
                print(vector)
            print("All 16 dyadics, both knots and four rounded components match the Lean source.")
