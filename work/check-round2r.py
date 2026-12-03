"""Compile this round's bounds and audit the declarations in a fresh Lean process."""
import argparse
import os
from pathlib import Path
import re
import runpy
import subprocess

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
build = work / "round2r-kernel"
build.mkdir(exist_ok=True)
tail = runpy.run_path(str(work / "run-remaining-tail.py"))
base, digest = tail["BASE"], tail["digest"]
env = tail["environment"]()
env["LEAN_PATH"] = os.pathsep.join(map(str, [
    build, work / "round2q-row-kernel", work / "round2q-kernel",
    work / "round2q-row-proofs", work / "round2p-kernel", env["LEAN_PATH"],
]))
parser = argparse.ArgumentParser()
mode = parser.add_mutually_exclusive_group()
mode.add_argument("--tolerance-only", action="store_true")
mode.add_argument("--front-only", action="store_true")
args = parser.parse_args()
full = not (args.tolerance_only or args.front_only)
extra = work/"round2r-extra"
sources, declarations, imports = [], [], []
if not args.front_only:
    sources.append(out/"Round2rTolerance.lean")
    declarations += ["LastRow.scaled_center", "LastRow.scaled_center_norm", "LastRow.hundredfold_budget"]
    imports.append("Round2rTolerance")
if not args.tolerance_only:
    sources += [extra/"Round2rRightMarker.lean", extra/"Round2rColdMarker.lean",
                out/"Round2rMarker.lean", out/"Round2rSection.lean", out/"Round2rFront.lean"]
    declarations += ["VolumeFlow.last_four_window", "VolumeFlow.momentum_at_marker",
                     "VolumeFlow.quarter_marker", "VolumeFlow.quarter_agrees",
                     "cold_marker_right", "marker_slope_of_node", "matched_marker_slope",
                     "marker_first_unit", "matched_front"]
    imports.append("Round2rFront")
if full:
    sources += [work/"round2q-row-proofs/Round2qMatrixNorm.lean",
                extra/"Round2rSecants.lean", extra/"Round2rDerivativeRows.lean", out/"Round2rPhysical.lean"]
    declarations += ["LastRow.every_row", "LastRow.all_center", "frozen_row_norm",
                     "four_secant_of_pointwise", "four_derivative_expansion", "four_secant_of_rows",
                     "orbit_from_signed_jumps", "orbit_from_scaled_jumps"]
    imports.append("Round2rPhysical")

def check(src, root, artifact=None):
    cmd = [base["LEAN"], "-j", "1", "--root=" + str(root)]
    if artifact:
        cmd.extend(["-o", str(artifact)])
    p = subprocess.run([*cmd, str(src)], cwd=root, env=env,
                       capture_output=True, encoding="utf8")
    message = p.stdout + p.stderr
    if p.returncode:
        raise RuntimeError(message)
    base["validate"](message)
    return message

lines = []
if full:
    joined = work / "round2q-joined.log"
    record = joined.read_text(encoding="utf8")
    assert record.startswith("round2q-left-kernel.log sha256=" + digest(work/"round2q-left-kernel.log") + "\n")
    modules = re.findall(r"^(\w+) source=(\w+) olean=(\w+)$", record, re.M)
    expected = [f"Round2qDataRows{i:02}" for i in range(42)] + ["Round2qDataAll", "Round2qDataOrbit"]
    assert [m for m, _, _ in modules] == expected
    for module, source, artifact in modules:
        assert digest(work/"round2q-row-proofs"/(module+".lean")) == source
        assert digest(work/"round2q-row-kernel"/(module+".olean")) == artifact
    lines.append(f"joined sha256={digest(joined)}")
for src in sources:
    artifact = build/(src.stem+".olean")
    check(src, src.parent, artifact)
    lines.append(f"{src.stem} source={digest(src)} olean={digest(artifact)}")
query = build / "Audit.lean"
qualified = [("HopfSpec." if d.startswith("VolumeFlow.") else "HopfSpec.MixedReport.") + d
             for d in declarations]
query.write_text("".join("import " + name + "\n" for name in imports) +
                 "".join("#print axioms " + name + "\n" for name in qualified),
                 encoding="utf8")
message = check(query, build)
for name in qualified:
    key = re.escape(name)
    match = re.search(rf"^'{key}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)\s*$",
                      message, re.M)
    assert match and (not match[1] or set(match[1].split(", ")) <= tail["ALLOWED"]), name
log = build / ("audit.log" if full else ("front.log" if args.front_only else "tolerance.log"))
log.write_text("\n".join([*lines, message]), encoding="utf8")
print(f"{len(declarations)} declarations audited; {log.name} sha256={digest(log)}")
