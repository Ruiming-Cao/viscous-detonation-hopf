"""Exact integer Taylor certificates for the selected phase shooting box."""
from fractions import Fraction as Q
from hashlib import sha256
from itertools import zip_longest
from math import ceil
from pathlib import Path
import re
from zipfile import ZipFile

D = 10**36
M = 2500*D**3
DEGREE = 12
INITIAL = [-8789200*10**21, 2327831*10**21, 37*10**25]
def add(a, b):
    return [x + y for x, y in zip_longest(a, b, fillvalue=0)]


def mul(a, b):
    product = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            product[i + j] += x * y
    return product


def scale(k, poly):
    return [k * x for x in poly]


def field(polys):
    """Integer numerators of the three nonzero core coordinates on S=0."""
    x, y, flux = polys
    volume = add([D], x)
    square = mul(x, x)
    momentum = add(scale(49377, x), scale(10000, y))
    energy = add(scale(50000, y), scale(623, x))
    return [scale(D, add(scale(D, momentum), scale(50000, square))),
            mul(volume, add(scale(D, energy), scale(-25000, square))),
            scale(50000, mul(mul(volume, volume), flux))]


def predict(initial, inv_step):
    polys = [[value] for value in initial]
    for n in range(DEGREE):
        numerators = field(polys)
        for poly, component in zip(polys, numerators):
            poly.append(round(Q(component[n] * D, M * inv_step * (n + 1))))
    return polys


def generate(initial=INITIAL, entry=10**12):
    last = initial  # All entries and radii are in units of 10^-36.
    rows = []
    for i in range(201):
        inv_step = 200 if i < 200 else 500
        polys = predict(last, inv_step)
        defect = 0
        for component, poly in zip(field(polys), polys):
            derivative = [k * poly[k] for k in range(1, len(poly))]
            residual = add(component, scale(-inv_step * (M // D), derivative))
            defect = max(defect, sum(map(abs, residual)))

        def speed(r):
            x, y, flux = [Q(sum(map(abs, poly)), D) + r for poly in polys]
            lipschitz = max(24 + 40*x, (1+x)*(22+20*x) + 20*y + x + 10*x*x + 2*r,
                            20*(1+x)**2 + 40*(1+x)*flux)
            energy = polys[1]
            excess = Q(energy[0] + sum(map(abs, energy[1:])), D) + r - Q(41, 10000)
            exponent = 72 if excess <= 0 else min(72, int(Q(5, 2) / excess))
            source = 120 * (1 + r/10 + flux) / Q(27, 10)**exponent
            return lipschitz*r + Q(defect, M) + 10*source, exponent

        radius = entry
        for _ in range(160):
            bound, exponent = speed(Q(radius, D))
            need = entry + ceil(bound * D / inv_step)
            if need <= radius:
                break
            radius = max(need + 1, entry + ceil(Q(1001, 1000) * (need - entry)))
        else:
            raise ValueError(f"No enclosing radius for row {i}")
        last = [sum(poly) for poly in polys]
        rows.append((polys, entry, radius, exponent))
        entry = radius
    return rows

def audit(out, rows):
    report = (out/"HopfSpec-build.txt").read_text(encoding="utf-8")
    baseline = (out/"HopfSpec-round09m-ignition-build.txt").read_text(encoding="utf-8")

    def hashes(log):
        return dict((name, digest) for digest, name in
                    re.findall(r"^([0-9a-f]{64})  (.+)$", log, re.M))

    def types(log):
        return dict(re.findall(r"^(HopfSpec\.[\w.]+)( (?!exit=)[^\n]*(?:\n [^\n]*)*)", log, re.M))

    files, old = hashes(report), hashes(baseline)
    additions = {"HopfSpec/Phase"+name+".lean" for name in
                 ("Polynomial","TubeField","TubeStep","TubeData","TubePassage")}
    assert set(files) == set(old) | additions
    assert {p for p in old if old[p] != files[p]} == {"HopfSpec/Audit.lean"}
    compiled = re.findall(r"^(.+?\.lean) exit=0$", report, re.M)
    assert len(compiled)==89 and set(compiled)=={p for p in files if p.endswith(".lean")}
    assert not re.search(r"warning:|error:|sorryAx", report)
    sig, prev = types(report), types(baseline)
    assert all(sig[name]==s for name,s in prev.items())
    new_types = [n for n in sig if n.startswith("HopfSpec.PhaseTube.")]
    assert len(new_types)==16
    assert all(f"'{n}' depends on axioms:" in report for n in new_types)
    final = sig["HopfSpec.PhaseTube.label_phase"]
    for token in ("selectedBox","ColdRun","leftParam","501 / 500","marker","phaseBox",
                  "79 / 100","7 / 10","ignitionTemp","tailEnergy","2000","HasDerivWithinAt"):
        assert token in final, token
    result = re.search(r"^Checked (\d+) named project declarations\..+?\[(.+?)\]", report, re.M)
    assert int(result[1])>758
    assert set(result[2].split(", "))=={"propext","Classical.choice","Quot.sound"}
    package = out/"HopfSpec-Lean.zip"
    with ZipFile(package) as archive:
        assert archive.testzip() is None
        assert set(archive.namelist())=={"HopfSpec/"+p for p in files}|{"HopfSpec/build-audit.txt"}
        assert archive.read("HopfSpec/build-audit.txt")==(out/"HopfSpec-build.txt").read_bytes()
        for name,digest in files.items():
            raw=(out/"HopfSpec"/name).read_bytes()
            assert sha256(raw).hexdigest()==digest and archive.read("HopfSpec/"+name)==raw
            if name.endswith(".lean"):
                assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", raw.decode("utf-8"), re.M)
    # Check geometry again using physical clock and chart coordinates.
    lower_volume = min(1+Q(p[0][0]-sum(map(abs,p[0][1:]))-r,D) for p,_,r,_ in rows[:-1])
    p,_,r,_ = rows[-1]
    upper_end = 1+Q(sum(p[0])+r,D)
    assert lower_volume > Q(628015,10**6) and upper_end < Q(628005,10**6)
    for (p1,_,r1,_),(p2,e2,_,_) in zip(rows,rows[1:]):
        assert r1==e2 and [sum(q) for q in p1]==[q[0] for q in p2]
    print(f"PASS: {len(rows)} rows, {len(prev)} inherited types, {len(new_types)} new printed types, "
          f"{len(compiled)} modules, {result[1]} declarations")
    print(f"min_volume_before_last={lower_volume} upper_end_volume={upper_end}")
    print("archive_sha256="+sha256(package.read_bytes()).hexdigest())
def render(rows):
    body = ["import HopfSpec.PhaseTubeField", "", "namespace HopfSpec.PhaseTube",
            "set_option maxRecDepth 8000", "set_option maxHeartbeats 6000000", ""]
    for i, (p,entry,radius,k) in enumerate(rows):
        args = [str(v) for v in p]+list(map(str,[entry,radius,k,200 if i<200 else 500]))
        body.append(f"private def r{i} : Row := ⟨" + ", ".join(args) + "⟩")
    body += ["", "private def data : Array Row := #["+", ".join(f"r{i}" for i in range(len(rows)))+"]",
             "def row (i : ℕ) : Row := data[i]?.getD default", "",
             "def joins (a b : Row) : Bool := decide (a.x.sum=b.x.headD 0 ∧ a.y.sum=b.y.headD 0 ∧",
             "  a.j.sum=b.j.headD 0 ∧ a.radius=b.entry)", "",
             "def lower (d : Row) (p : Poly) : ℚ := ((p.headD 0-mag p.tail-d.radius:ℤ):ℚ)/den",
             "def upper (d : Row) (p : Poly) : ℚ := ((p.headD 0+mag p.tail+d.radius:ℤ):ℚ)/den",
             "def lastGeometry (d : Row) : Bool := decide (",
             "  62/100 ≤ 1+lower d d.x ∧ 1+upper d d.x ≤ 64/100 ∧",
             "  28/100 ≤ 623/10000+lower d d.y ∧ 623/10000+upper d d.y ≤ 32/100 ∧",
             "  90/100 ≤ 1-rQ d/10-upper d d.j ∧ 1+rQ d/10-lower d d.j ≤ 98/100 ∧",
             "  4/100 ≤ lower d d.j ∧ upper d d.j ≤ 9/100 ∧",
             "  1+((d.x.sum+d.radius:ℤ):ℚ)/den < 628005/1000000)", "",
             "def okAt (i : ℕ) : Bool := checked (row i) && (if i<200 then",
             "  decide ((row i).invStep=200 ∧ 628015/1000000 < 1+lower (row i) (row i).x) && joins (row i) (row (i+1))",
             "  else decide ((row i).invStep=500) && lastGeometry (row i))", ""]
    # Chunk the kernel checks so that evaluation shares no large proof terms.
    for lo in range(0,len(rows),8):
        n=min(8,len(rows)-lo)
        body.append(f"private theorem block{lo} : ∀ j : Fin {n}, okAt ({lo}+j.val)=true := by decide +kernel")
    body += ["", "theorem table_checked {i : ℕ} (hi : i<201) : okAt i=true := by"]
    for lo in range(0,200,8):
        body += [f"  by_cases h{lo} : i<{lo+8}",
                 f"  · have e : {lo}+(i-{lo})=i := by omega",
                 f"    exact e ▸ block{lo} ⟨i-{lo},by omega⟩"]
    body += ["  have e : 200+(i-200)=i := by omega",
             "  exact e ▸ block200 ⟨i-200,by omega⟩", "", "end HopfSpec.PhaseTube", ""]
    return "\n".join(body)

if __name__=='__main__':
    rows=generate()
    output = Path(__file__).resolve().parents[1]/"outputs/HopfSpec/HopfSpec/PhaseTubeData.lean"
    import sys
    if "--write" in sys.argv:
        output.write_text(render(rows), encoding="utf-8")
    elif "--audit" in sys.argv:
        assert output.read_text(encoding="utf-8")==render(rows)
        audit(output.parents[2], rows)
    for i in [0,149,199,200]:
        p,e,r,k=rows[i]
        print(i, [float(Q(sum(q),D)) for q in p],float(Q(r,D)),k)
