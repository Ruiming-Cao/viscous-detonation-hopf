from hashlib import sha256
from pathlib import Path
import re
from shutil import copy2
from zipfile import ZipFile

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
project = out / "HopfSpec"
logfile = out / "HopfSpec-build.txt"
log = logfile.read_text(encoding="utf-8")
old = (out / "HopfSpec-round08b-build.txt").read_text(encoding="utf-8")


def hashes(logtext):
    return {p: h for h, p in re.findall(r"^([0-9a-f]{64})  (.+)$", logtext, re.M)}


current, baseline = hashes(log), hashes(old)
assert {p for p in baseline if current.get(p) != baseline[p]} == {
    "HopfSpec/BurntTail.lean", "HopfSpec/Audit.lean"
}
# Both previously public graph existence theorems keep their printed types.
def checked_type(text, name):
    lines = text.splitlines()
    start = next(i for i, line in enumerate(lines) if line.startswith("HopfSpec." + name + " "))
    end = start + 1
    while end < len(lines) and lines[end].startswith(" "):
        end += 1
    return "\n".join(lines[start:end])

for old_name in ("burnt_tail_graph", "burnt_tail_chart"):
    assert checked_type(log, old_name) == checked_type(old, old_name)
compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(set(compiled)) == len(compiled) == 35
assert set(compiled) == {p for p in current if p.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
for name in ["burnt_uniform_cutoff", "burnt_trace_derivative_ae", "burnt_residual_certificate",
             "burnt_remainder_lipschitz", "calibrated_rate_bounds"]:
    assert f"HopfSpec.{name}' depends on axioms:" in log
with ZipFile(out / "HopfSpec-Lean.zip") as archive:
    assert archive.testzip() is None
    assert archive.read("HopfSpec/build-audit.txt") == logfile.read_bytes()
    for p, digest in current.items():
        content = (project / p).read_bytes()
        assert sha256(content).hexdigest() == digest
        assert archive.read("HopfSpec/" + p) == content
        if p.endswith(".lean"):
            assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", content.decode(), re.M)
clean = Path(re.search(r"^Project output \(empty at start\): (.+)$", log, re.M)[1])
assert clean.parent == work
for p in compiled:
    rel = Path(p).with_suffix(".olean")
    dest = work / "hopf-build" / rel
    dest.parent.mkdir(exist_ok=True, parents=True)
    copy2(clean / rel, dest)
print(re.search(r"^Checked \d+ named project declarations\..+$", log, re.M)[0])
print("35 cleanly compiled Lean modules, no warnings or proof placeholders.")
print("Archive, source hashes, core statement and previous model formulas verified.")
