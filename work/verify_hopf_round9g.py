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
baseline = (out / "HopfSpec-round09f-build.txt").read_text(encoding="utf-8")

def hashes(text):
    return {p: h for h, p in re.findall(r"^([0-9a-f]{64})  (.+)$", text, re.M)}

def declarations(text):
    return dict(re.findall(r"^(HopfSpec\.\w+)( [^\n]*(?:\n [^\n]*)*)", text, re.M))

sources, before = hashes(log), hashes(baseline)
assert {p for p in before if sources[p] != before[p]} == {"HopfSpec/Audit.lean"}
assert set(sources) - set(before) == {
    "HopfSpec/FastWeight.lean", "HopfSpec/FastVariation.lean", "HopfSpec/FastSection.lean"}
now, prior = declarations(log), declarations(baseline)
assert len(prior) > 100
assert all(now[k] == v for k, v in prior.items())
for name, tokens in {
    "fast_tangent_step": ["unitSegment", "fastTangentStep", "11 / 1000"],
    "fast_section_derivative": ["fastFiber 1", "fastFiber 0", "DifferentiableAt", "deriv", "G ^ 4 / 2"],
    "fast_section_chord": ["sectionFast", "y - x", "G ^ 4 / 2"],
    "fast_section_range": ["StrictMonoOn", "∃!", "Icc", "fastFiber", "m * w"],
    "fast_section_half_width": ["18 / 10 ^ 16", "blockWidth"],
    "fast_target_preimage": ["∃!", "18 / 10 ^ 16", "blockCenter 0", "fastFiber 0"],
    "base_fast_section_certificate": ["∃", "UpstreamControl", "fastFiber", "solvesOn", "w 4", "sectionFast"]
}.items():
    assert all(t in now["HopfSpec." + name] for t in tokens), (name, now["HopfSpec." + name])
    assert f"HopfSpec.{name}' depends on axioms:" in log

compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(set(compiled)) == len(compiled) == 64
assert set(compiled) == {p for p in sources if p.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
summary = re.search(r"^Checked (\d+) named project declarations\..+$", log, re.M)
assert int(summary[1]) > 568
assert set(re.search(r"Transitive axioms: \[(.*?)\]", summary[0])[1].split(", ")) == {
    "propext", "Quot.sound", "Classical.choice"}

with ZipFile(out / "HopfSpec-Lean.zip") as archive:
    assert archive.testzip() is None
    assert set(archive.namelist()) == {"HopfSpec/" + p for p in sources} | {"HopfSpec/build-audit.txt"}
    assert archive.read("HopfSpec/build-audit.txt") == log_path.read_bytes()
    for p, expected in sources.items():
        data = (project / p).read_bytes()
        assert sha256(data).hexdigest() == expected and archive.read("HopfSpec/" + p) == data
        if p.endswith(".lean"):
            assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", data.decode(), re.M)

clean = Path(re.search(r"^Project output \(empty at start\): (.+)$", log, re.M)[1])
assert clean.parent == work
for p in compiled:
    binary = Path(p).with_suffix(".olean")
    copy2(clean / binary, work / "hopf-build" / binary)
print(summary[0])
print(f"Verified 64 modules and {len(prior)} existing printed signatures against round 9f.")
print("Verified physical observable, derivative, fiber image, half-width, source hashes and ZIP.")
print("ZIP SHA256", sha256((out / "HopfSpec-Lean.zip").read_bytes()).hexdigest())
