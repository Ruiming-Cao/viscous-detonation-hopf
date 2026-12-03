from hashlib import sha256
from pathlib import Path
import re
from shutil import copy2
from zipfile import ZipFile

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
project = out / "HopfSpec"
log_path = out / "HopfSpec-build.txt"
log = log_path.read_text(encoding="utf-8")
base = (out / "HopfSpec-round08c-build.txt").read_text(encoding="utf-8")


def hashes(text):
    return dict((path, digest) for digest, path in re.findall(
        r"^([0-9a-f]{64})  (.+)$", text, re.M))


def checked_type(text, name):
    lines = text.splitlines()
    start = next(i for i, line in enumerate(lines) if line.startswith("HopfSpec." + name + " "))
    end = start + 1
    while end < len(lines) and lines[end].startswith(" "):
        end += 1
    return "\n".join(lines[start:end])


sources, old = hashes(log), hashes(base)
assert {path for path in old if old[path] != sources[path]} == {"HopfSpec/Audit.lean"}
assert set(sources) - set(old) == {"HopfSpec/" + name + ".lean" for name in (
    "BurntResidualSmooth", "FourPointEstimate", "PerronDefect", "TraceRegularity",
    "BurntTraceIncrements", "BurntTraceTangent")}
for name in ("burnt_uniform_cutoff", "burnt_trace_derivative_ae", "FinalStatement"):
    assert checked_type(log, name) == checked_type(base, name)
signature = checked_type(log, "burnt_trace_tangent")
for s in ("HasFDerivAt", "LipschitzOnWith", "BurntTrapped", "burntJacobian", "2000", "4000"):
    assert s in signature
compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(set(compiled)) == len(compiled) == 41
assert set(compiled) == {p for p in sources if p.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
for name in ("burnt_residual_derivatives", "perron_defect_bound", "trace_regularity_of_increments",
             "burnt_trace_increments", "burnt_trace_tangent"):
    assert f"HopfSpec.{name}' depends on axioms:" in log
summary = re.search(r"^Checked (\d+) named project declarations\..+$", log, re.M)
assert int(summary[1]) > 345
assert set(re.search(r"Transitive axioms: \[(.*?)\]", summary[0])[1].split(", ")) == {
    "propext", "Quot.sound", "Classical.choice"}

with ZipFile(out / "HopfSpec-Lean.zip") as archive:
    assert archive.testzip() is None
    assert set(archive.namelist()) == {"HopfSpec/" + p for p in sources} | {"HopfSpec/build-audit.txt"}
    assert archive.read("HopfSpec/build-audit.txt") == log_path.read_bytes()
    for path, digest in sources.items():
        content = (project / path).read_bytes()
        assert sha256(content).hexdigest() == digest
        assert content == archive.read("HopfSpec/" + path)
        if path.endswith(".lean"):
            assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", content.decode(), re.M)
clean = Path(re.search(r"^Project output \(empty at start\): (.+)$", log, re.M)[1])
assert clean.parent == work
for path in compiled:
    rel = Path(path).with_suffix(".olean")
    dest = work / "hopf-build" / rel
    dest.parent.mkdir(exist_ok=True, parents=True)
    copy2(clean / rel, dest)
print(summary[0])
print("Verified 41 modules, no warnings, no placeholders, same frozen statement and model.")
print("Checked graph and tangent theorem signatures, clean artifacts, source hashes and archive.")
