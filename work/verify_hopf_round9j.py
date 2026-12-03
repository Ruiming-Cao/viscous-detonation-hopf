from hashlib import sha256
from pathlib import Path
from shutil import copy2
from zipfile import ZipFile
import re

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
project = out / "HopfSpec"
log_path = out / "HopfSpec-build.txt"
log = log_path.read_text(encoding="utf-8")
prior = (out / "HopfSpec-round09i-build.txt").read_text(encoding="utf-8")


def hashes(report):
    return dict((name, digest) for digest, name in
                re.findall(r"^([0-9a-f]{64})  (.+)$", report, re.M))


def signatures(report):
    return dict(re.findall(r"^(HopfSpec\.\w+)( [^\n]*(?:\n [^\n]*)*)", report, re.M))


old_sources, sources = hashes(prior), hashes(log)
new_modules = {"HopfSpec/" + s + ".lean" for s in ("ColdSlice", "DownstreamShooting", "DownstreamMatching")}
assert set(sources) == set(old_sources) | new_modules
assert {p for p in old_sources if sources[p] != old_sources[p]} == {"HopfSpec/Audit.lean"}
old_sig, sig = signatures(prior), signatures(log)
assert len(old_sig) >= 138 and all(sig[k] == v for k, v in old_sig.items())
expected = {
    "cold_slice_eq_iff": ["coldSlice", "↔", "freshEnergy"],
    "cold_slice_unique_labels": ["∃!", "coldSlice"],
    "cold_slice_flux_rate": ["19 ≤", "≤ 21", "HasDerivWithinAt"],
    "cold_slice_flux_decay": ["AntitoneOn", "Real.exp", "38 *"],
    "cold_slice_return": ["0 < σ", "σ < b 2", "∃!", "w t 3 = σ"],
    "cold_slice_realization": ["ColdRun", "∃!", "coldSlice"],
    "cold_slice_disk_tails": ["σ ^ 2", "ColdRun", "HasDerivWithinAt", "19 * σ"],
    "downstream_phase_unique": ["ColdPhaseArc", "∃!", "marker"],
    "downstream_phase_spec": ["downstreamPhase", "marker"],
    "phase_orbit_solves": ["solvesOn", "4 185", "184", "180", "downstreamPhase A + 1"],
    "cold_interval_balance": ["solvesOn", "ignitionTemp", "w t 2 + w t 3"],
    "phase_orbit_cold_plane": ["ignitionTemp", "185 2", "185 3"],
    "downstream_phase_error": ["3 *", "downstreamPhase A", "marker"],
    "downstream_arc_unique": ["LipschitzOnWith", "EqOn", "downstreamPhase A = HopfSpec.downstreamPhase B"],
    "downstream_residual_zero_iff": ["8 / 10 ^ 16", "downstreamResidual", "∃!", "sectionState"],
    "fixed_clock_matching_iff": ["solvesOn", "tailEnergy", "marker", "downstreamResidual", "↔", "JoinedProfile"],
    "downstream_trace_time": ["downstreamTrace", "180", "burntPoint"],
    "downstream_family_zero_iff": ["ColdPhaseArc", "tailEnergy", "familyResidual", "↔", "JoinedProfile"],
    "family_residual_continuous": ["Continuous", "downstreamTrace", "familyResidual"],
}
for name, fragments in expected.items():
    key = "HopfSpec." + name
    assert all(fragment in sig[key] for fragment in fragments), (name, sig[key])
    assert key + "' depends on axioms:" in log, name

compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(compiled) == len(set(compiled)) == 75
assert set(compiled) == {name for name in sources if name.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
summary = re.search(r"^Checked (\d+) named project declarations\..+$", log, re.M)
assert int(summary[1]) > 639
assert set(re.search(r"Transitive axioms: \[(.*?)\]", summary[0])[1].split(", ")) == {
    "propext", "Classical.choice", "Quot.sound"}

archive_path = out / "HopfSpec-Lean.zip"
with ZipFile(archive_path) as archive:
    assert archive.testzip() is None
    assert set(archive.namelist()) == {"HopfSpec/" + p for p in sources} | {"HopfSpec/build-audit.txt"}
    assert archive.read("HopfSpec/build-audit.txt") == log_path.read_bytes()
    for name, digest in sources.items():
        data = (project / name).read_bytes()
        assert sha256(data).hexdigest() == digest and archive.read("HopfSpec/" + name) == data
        if name.endswith(".lean"):
            assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", data.decode(), re.M)

clean = Path(re.search(r"^Project output \(empty at start\): (.+)$", log, re.M)[1])
assert clean.parent == work
for name in compiled:
    artifact = Path(name).with_suffix(".olean")
    copy2(clean / artifact, work / "hopf-build" / artifact)

print(summary[0])
print(f"Verified {len(compiled)} modules and {len(old_sig)} earlier printed signatures.")
print(f"Verified {len(expected)} round 9j theorems and archive contents.")
print("ZIP SHA256", sha256(archive_path.read_bytes()).hexdigest())
