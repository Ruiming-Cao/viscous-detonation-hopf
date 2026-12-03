"""Reproduce the left-cutoff cubic from the pinned collocation archive."""
from fractions import Fraction
from hashlib import sha256
from io import BytesIO
from pathlib import Path
import sys
from zipfile import ZipFile

from archived_npy import read_array


def replay(write=False):
    out = Path(__file__).resolve().parents[1] / "outputs"
    with ZipFile(out / "HopfSpec-round09a-candidate.zip") as archive:
        raw = archive.read("base-phase-collocation.npz")
    assert sha256(raw).hexdigest() == "d959402efea9d916cc038723447b48b287bd1041a75126af5f7e1a63d2c42018"
    t = Fraction(200-168, 200)
    with ZipFile(BytesIO(raw)) as arrays:
        assert read_array(arrays, "L", "<i8") == ((), (200,))
        shape, knots = read_array(arrays, "mesh", "<f8")
        dims, values = read_array(arrays, "coefficients", "<f8")
        assert shape == (3319,) and dims == (4,3318,8)
    [j] = [i for i in range(dims[1]) if knots[i] <= t < knots[i+1]]
    lo, hi = map(Fraction.from_float, knots[j:j+2])
    rows = [[Fraction.from_float(values[8*(k*dims[1]+j)+i]) for i in range(4)] for k in range(4)]
    h = t-lo
    value = [((a*h+b)*h+c)*h+d for a,b,c,d in zip(*rows)]
    assert max(map(abs,value)) < Fraction(9,10**30)
    def q(x):
        return f"({x.numerator}/{x.denominator})"
    source = "\n".join(["import HopfSpec.SectionArchive", "", "namespace HopfSpec.LeftFrame",
        f"/-- Left branch at spatial coordinate -168, zero-based spline cell {j}. -/",
        "def cutCell : ArcCubic :=", f"  ⟨{q(lo)},{q(hi)},",
        "   "+",\n   ".join("!["+",".join(map(q,row))+"]" for row in rows)+"⟩",
        "def cutQ (i : Fin 4) : ℚ :=", "  let h := (200-168)/200-cutCell.lo",
        "  ((cutCell.a i*h+cutCell.b i)*h+cutCell.c i)*h+cutCell.d i",
        "theorem cut_data : cutCell.lo ≤ (200-168)/200 ∧ (200-168)/200 < cutCell.hi ∧",
        "    ∀ i, |cutQ i| ≤ 9/10^30 := by decide +kernel", "#print axioms cut_data",
        "end HopfSpec.LeftFrame", ""])
    path = out / "LeftCutData.lean"
    if write:
        path.write_text(source, encoding="utf-8")
    assert path.read_text(encoding="utf-8")==source
    return f"Replayed NPZ at -168, left cubic cell {j}, all sixteen binary64 coefficients and both knots."


if __name__ == "__main__":
    print(replay("--write" in sys.argv))
