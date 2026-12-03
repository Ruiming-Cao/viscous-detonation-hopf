"""Recover the archived right cubic and certify the recentered Taylor data."""
from fractions import Fraction as Q
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import sys

from archived_npy import read_array
from phase_tube import D, generate

out = Path(__file__).resolve().parents[1] / "outputs"


def data():
    with ZipFile(out / "HopfSpec-round09a-candidate.zip") as archive:
        raw = archive.read("base-phase-collocation.npz")
    assert sha256(raw).hexdigest() == "d959402efea9d916cc038723447b48b287bd1041a75126af5f7e1a63d2c42018"
    with ZipFile(BytesIO(raw)) as stored:
        assert read_array(stored, "R", "<f8") == ((), (1.,))
        shape, mesh = read_array(stored, "mesh", "<f8")
        assert shape == (3319,) and mesh[0] == 0 and mesh[-1] == 1
        assert all(x < y for x, y in zip(mesh, mesh[1:]))
        cs, coeff = read_array(stored, "coefficients", "<f8")
        assert cs == (4, 3318, 8)
    def values(degree, cell):
        start = 8*(degree*cs[1]+cell)+4
        return list(map(Q.from_float, coeff[start:start+4]))
    polys = [values(k, cs[1]-1) for k in range(4)]
    h = 1-Q.from_float(mesh[-2])
    end = [((a*h+b)*h+c)*h+d for a,b,c,d in zip(*polys)]
    label = [end[0]-1, end[1]-Q(623,10000), end[3]]
    rounded = [round(x*10**24) for x in label]
    def rat(x):
        return f"({x.numerator}/{x.denominator})"
    def vector(v):
        return "!["+",".join(map(rat,v))+"]"
    lines = ["import HopfSpec.PhaseTubePassage", "", "namespace HopfSpec.ShootingCenter",
             "def lastWidth : ℚ := "+rat(h)]
    for name, p in zip("ABCD", polys):
        lines += [f"def cubic{name} : Fin 4 → ℚ := "+vector(p)]
    lines += ["def rawQ (i : Fin 4) : ℚ :=",
              "  ((cubicA i*lastWidth+cubicB i)*lastWidth+cubicC i)*lastWidth+cubicD i",
              "def phaseQ : Fin 4 → ℚ := "+vector(values(3,0)),
              "def labelQ : Fin 3 → ℚ := ![rawQ 0-1,rawQ 1-623/10000,rawQ 3]",
              "def rounded : Fin 3 → ℤ := !["+",".join(map(str,rounded))+"]",
              "end HopfSpec.ShootingCenter", ""]
    return "\n".join(lines), rounded


def render_rows(rows):
    lines = ["import PhaseNormalTube", "", "namespace HopfSpec.ShootingCenter",
             "open PhaseTube PhaseNormal", "set_option maxRecDepth 10000",
             "set_option maxHeartbeats 8000000", ""]
    for i,(p,entry,r,k) in enumerate(rows):
        args = [*p,entry,r,k,200 if i<200 else 500]
        lines.append(f"private def r{i} : Row := ⟨"+", ".join(map(str,args))+"⟩")
    lines += ["private def data : Array Row := #["+",".join(f"r{i}" for i in range(201))+"]",
              "def item (i : ℕ) : Row := data[i]?.getD default",
              "private def good (i : ℕ) : Bool := checked (item i) &&",
              "  (if i<200 then joins (item i) (item (i+1)) else true)", ""]
    for i in range(0,201,8):
        lines.append(f"private theorem block{i} : ∀ j : Fin {min(8,201-i)}, good ({i}+j.val)=true := by decide +kernel")
    lines += ["private theorem allGood {i : ℕ} (hi : i<201) : good i=true := by"]
    for i in range(0,200,8):
        lines += [f"  by_cases b{i} : i<{i+8}", f"  · have e : {i}+(i-{i})=i := by omega",
                  f"    exact e ▸ block{i} ⟨i-{i},by omega⟩"]
    lines += ["  have e : 200+(i-200)=i := by omega", "  exact e ▸ block200 ⟨i-200,by omega⟩",
              "theorem passes {i : ℕ} (h : i<201) : checked (item i)=true :=",
              "  (Bool.and_eq_true_iff.mp (allGood h)).1",
              "theorem joined {i : ℕ} (h : i<200) : joins (item i) (item (i+1))=true := by",
              "  simpa [h] using (Bool.and_eq_true_iff.mp (allGood (i:=i) (by omega))).2",
              "theorem geometry : ∀ i : Fin 201, rowTest i.val (item i.val) := by",
              "  unfold rowTest; decide +kernel", "#print axioms passes", "#print axioms joined",
              "#print axioms geometry", "end HopfSpec.ShootingCenter", ""]
    return "\n".join(lines)


def replay(write=False):
    source, rounded = data()
    rows = generate([x*10**12 for x in rounded], 10**21+10**12)
    for name, s in [("CenterData",source),("CenterRows",render_rows(rows))]:
        p = out / (name+".lean")
        if write:
            p.write_text(s, encoding="utf-8")
        assert p.read_text(encoding="utf-8")==s
    assert len(rows)==201 and D==10**36
    return "Verified the SHA-pinned NPZ, all right endpoint cubic coefficients, phase node and 201 recentered rows."


if __name__=="__main__":
    print(replay("--write" in sys.argv))
