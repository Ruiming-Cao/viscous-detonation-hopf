from hashlib import sha256
from pathlib import Path
import re
import subprocess
import sys
from shutil import copy2
from zipfile import ZipFile

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
project = out / "HopfSpec"
log_path = out / "HopfSpec-build.txt"
log = log_path.read_text(encoding="utf-8")
baseline = (out / "HopfSpec-round09g-build.txt").read_text(encoding="utf-8")

def hashes(text):
    return {p: h for h, p in re.findall(r"^([0-9a-f]{64})  (.+)$", text, re.M)}

def declarations(text):
    return dict(re.findall(r"^(HopfSpec\.\w+)( [^\n]*(?:\n [^\n]*)*)", text, re.M))

sources, before = hashes(log), hashes(baseline)
assert {p for p in before if sources[p] != before[p]} == {"HopfSpec/Audit.lean", "HopfSpec/FastWeight.lean"}
assert set(sources) - set(before) == {
    "HopfSpec/CenterInput.lean", "HopfSpec/CenterGrowth.lean",
    "HopfSpec/CommonSection.lean", "HopfSpec/SectionArchive.lean"}
now, prior = declarations(log), declarations(baseline)
assert len(prior) > 100
assert all(now[k] == v for k, v in prior.items())
for name, tokens in {
    "weighted_cutoff_size": ["tangentWeight", "d.left 0", "4 / 10 ^ 30"],
    "four_unit_fast_drift": ["solvesOn", "baseField", "fastPhysical", "105 / 10 ^ 36"],
    "section_fast_input_error": ["fastFiber 0", "fastFiber 1", "sectionFast", "fastPlus", "11 / 10 ^ 35"],
    "normalized_section_center": ["sectionFast", "blockCenter 0", "78 / 10 ^ 35", "34 / 10 ^ 35"],
    "section_center_enclosure": ["25 / 10 ^ 15", "11 / 10 ^ 15"],
    "normalized_center_oscillation": ["sectionFast", "221 / 10 ^ 36"],
    "common_fast_targets": ["fastFiber 1", "8 / 10 ^ 16", "∃!", "sectionFast", "fastFiber 0"],
    "section_archive_size": ["sectionArchivePoint", "1 / 10 ^ 30"],
    "common_downstream_projection": ["2 / 10 ^ 17", "sectionArchivePoint", "fastPhysical", "∃!"],
    "common_archived_projection": ["∃!", "fastPhysical", "sectionArchivePoint"],
    "base_common_section_realization": ["∃!", "8 / 10 ^ 16", "w 4", "sectionFast", "solvesOn"],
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
assert len(set(compiled)) == len(compiled) == 68
assert set(compiled) == {p for p in sources if p.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
summary = re.search(r"^Checked (\d+) named project declarations\..+$", log, re.M)
assert int(summary[1]) > 586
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
subprocess.run([sys.executable, str(work / "section_archive_9h.py")], check=True)
print(summary[0])
print(f"Verified 68 modules and {len(prior)} existing printed signatures against round 9g.")
print("Verified four-unit drift, center and oscillation, fixed physical target interval, archive and conditional matching.")
print("ZIP SHA256", sha256((out / "HopfSpec-Lean.zip").read_bytes()).hexdigest())
