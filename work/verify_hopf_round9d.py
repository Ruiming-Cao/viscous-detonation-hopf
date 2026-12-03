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
base = (out / "HopfSpec-round09c-build.txt").read_text(encoding="utf-8")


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
assert {p for p in old if sources[p] != old[p]} == {"HopfSpec/Audit.lean", "HopfSpec/FirstBlockField.lean"}
assert set(sources) - set(old) == {"HopfSpec/" + s + ".lean" for s in ("NodeCandidate", "ReversibleBlock", "FirstJoin")}
for name in ("FinalStatement", "burnt_trace_increments", "burnt_trace_tangent",
             "finite_phase_matching_iff", "base_wave_of_shooting_bounds", "base_tail_block", "block_matching_iff",
             "base_first_forward_block", "base_first_block_spread"):
    assert checked_type(log, name) == checked_type(base, name)
for name, words in (
    ("base_tail_block", ("ExactTailCoordinates", "HasFDerivAt", "blockCenter", "blockWidth", "linearTail", "fderiv", "36", "32")),
    ("block_matching_iff", ("ExactTailCoordinates", "phaseResidual", "185", "184", "Tendsto")),
    ("base_first_forward_block", ("ExactTailCoordinates", "solvesOn", "HasFDerivAt", "fderiv", "firstBlockReference", "blockWidth", "Real.exp", "26", "11")),
    ("base_first_block_spread", ("ExactTailCoordinates", "blockCenter", "blockWidth", "11", "firstBlockReference")),
    ("first_join_derivative", ("HasFDerivAt", "firstJoinResidual", "fst", "snd", "fderiv")),
    ("first_join_root_spec", ("firstJoinRoot", "ball", "nodeBox", "30000000", "firstJoinResidual")),
    ("first_join_unique", ("∃!", "nodeBox", "firstJoinResidual")),
    ("first_join_right_inverse", ("e.symm", "30000000", "-fderiv")),
    ("first_join_tangent", ("fderiv", "d.back 1", "firstJoinRoot", "d.left 1")),
    ("first_join_gluing", ("solvesOn", "profileField", "Icc 0 1", "Icc 1 2", "firstJoinRoot")),
    ("first_join_species", ("Real.exp", "33", "36", "firstJoinRoot")),
    ("tail_linearization", ("burntRadius", "HasFDerivAt", "fderiv", "tailErrorGain"))):
    assert all(word in checked_type(log, name) for word in words)
compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(set(compiled)) == len(compiled) == 55
assert set(compiled) == {p for p in sources if p.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
for name in ("burnt_path_increments", "linearTail_deriv", "linearTail_bounded", "tail_nonlinear_lip",
             "tail_pair_linear_error", "tail_linearization", "base_tail_block", "roundedBlockProjection_mem",
             "base_cutoff_species", "block_matching_iff", "unit_flow", "unit_flow_differential",
             "unit_linear_flow", "firstBlockReference_deriv", "firstBlock_species",
             "base_first_forward_block", "base_first_block_spread",
             "node_center_rounding", "baseField_derivatives_on", "hot_block_species", "signed_node_flows", "node_back_separation", "node_back_jacobian_lower", "node_round_trip", "base_first_join_data", "first_join_derivative", "first_join_right_inverse", "first_join_root_spec", "first_join_unique", "first_join_root_derivative", "first_join_gluing", "first_join_species", "first_join_tangent"):
    assert f"HopfSpec.{name}' depends on axioms:" in log
summary = re.search(r"^Checked (\d+) named project declarations\..+$", log, re.M)
assert int(summary[1]) > 426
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
print("Verified 55 modules, no warnings, no placeholders, same frozen statement and model.")
print("Verified frozen statement, preserved endpoint and cutoff types, signed flows, matching, right inverse, tangent, species, hashes and archive.")
