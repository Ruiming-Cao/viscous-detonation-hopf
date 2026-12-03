"""Compile the right certificates or the left frame and its three-arc extension."""
from hashlib import sha256
from fractions import Fraction
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
lean = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
baseline = next(line.split(": ", 1)[1] for line in
                (out / "HopfSpec-build.txt").read_text(encoding="utf-8").splitlines()
                if line.startswith("Project output (empty at start): "))
assert sha256((out / "HopfSpec-Lean.zip").read_bytes()).hexdigest() == (
    "6f107acec1365cd44680b0b935a04eec066d720cab1eeeb200fc35a508a840e0")
log = [subprocess.check_output([lean, "--version"], text=True).strip()]
center = "--center" in sys.argv
normal = center or "--normal" in sys.argv
names = ["FixedPhaseReference", "FixedPhaseRight"]
if normal:
    names += ["PhaseNormalBounds", "PhaseNormalTube", "PhaseNormal"]
    # Independently replay the inequalities on the actual archived Taylor rows.
    from phase_tube import generate, D

    rows = generate()
    table = (out / "HopfSpec/HopfSpec/PhaseTubeData.lean").read_text(encoding="utf-8")
    peak = (Fraction(0), 0)
    for i, (poly, entry, radius, exponent) in enumerate(rows):
        inv_step = 200 if i < 200 else 500
        row = f"private def r{i} : Row := ⟨" + ", ".join(
            map(str, [*poly, entry, radius, exponent, inv_step])) + "⟩"
        assert row in table
        bounds = [(Fraction(p[0]-sum(map(abs, p[1:]))-radius, D),
                   Fraction(p[0]+sum(map(abs, p[1:]))+radius, D)) for p in poly]
        assert -Fraction(2, 5) <= bounds[0][0] <= bounds[0][1] <= 0
        assert -Fraction(1, 4) <= bounds[1][0] <= bounds[1][1] <= Fraction(1, 4)
        assert 0 <= bounds[2][0] <= bounds[2][1] <= Fraction(7, 100)
        assert Fraction(radius, D) <= Fraction(1, 100)
        cap = Fraction(501, 500)-Fraction(i, 200)
        peak = max(peak, ((bounds[1][1]-Fraction(41, 10000))*(8+104*cap), i))
    assert len(rows) == 201 and peak[0] <= Fraction(25, 12)
    assert Fraction(39, 4000)/(1-Fraction(39, 4000)) == Fraction(39, 3961) < Fraction(1, 100)
    log.append(f"Verified 201 rows with exact fractions; envelope maximum {peak[0]} at row {peak[1]}.")
if center:
    from shooting_center import replay
    log.append(replay())
    names += ["CenterData", "CenterRows", "CenterSeparation", "CenterRight"]
batch = "--left-batch" in sys.argv
left = batch or "--left" in sys.argv
if left:
    from left_section_archive import replay
    log.append(replay())
    names = ["LeftStableRows", "LeftFrame", "LeftCutData", "LeftSection"]
    if batch:
        names += ["LeftPlaneChart", "LeftBatch"]
with tempfile.TemporaryDirectory(prefix="phase-right-", dir=work) as build:
    libs = [build, baseline, work / "reuse-lib",
            *sorted((formal / ".lake/packages").glob("*/.lake/build/lib/lean"))]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libs)))
    for name in names:
        path = out / (name + ".lean")
        result = subprocess.run([lean, f"--root={out}", "-o", Path(build) / (name + ".olean"), path],
                                env=env, capture_output=True)
        detail = (result.stdout + result.stderr).decode("utf-8").strip()
        print(detail.encode("ascii", "backslashreplace").decode("ascii"), flush=True)
        if result.returncode or "warning:" in detail or "sorryAx" in detail:
            raise SystemExit(result.returncode or 1)
        if name != "CenterData":
            assert "depends on axioms:" in detail
        source = path.read_text(encoding="utf-8")
        audited = re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", detail)
        assert {n.rsplit(".", 1)[-1] for n, _ in audited} == set(
            re.findall(r"^#print axioms (\w+)", source, re.M))
        assert all(set(ax.split(", ")) <= {"propext", "Classical.choice", "Quot.sound"} for _, ax in audited)
        log.extend([f"{path.name} exit=0 sha256={sha256(path.read_bytes()).hexdigest()}", detail])
(work / ("phase-left-batch.log" if batch else "phase-left-frame.log" if left else "phase-center.log" if center else "phase-normal.log" if normal else "fixed-phase-right.log")).write_text(
    "\n".join(log) + "\n", encoding="utf-8")
