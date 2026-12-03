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
base = (out / "HopfSpec-round09e-build.txt").read_text(encoding="utf-8")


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
assert {p for p in old if sources[p] != old[p]} == {"HopfSpec/Audit.lean", "HopfSpec/FirstBlock.lean"}
assert set(sources) - set(old) == {"HopfSpec/" + s + ".lean" for s in ("FastMode", "ReverseGrowth", "Upstream")}
for name in ("FinalStatement", "burnt_trace_increments", "burnt_trace_tangent",
             "finite_phase_matching_iff", "base_wave_of_shooting_bounds", "base_tail_block", "block_matching_iff",
             "base_first_forward_block", "base_first_block_spread", "first_join_tangent",
             "first_join_root_spec", "first_join_gluing", "first_join_unique", "first_join_derivative",
             "multi_join_unique", "multi_join_error", "multi_join_gluing", "multi_join_block_solve", "multi_join_center_defect"):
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
    ("archived_arc_chord_error", ("archivedArc", "arcValue", "arcChord", "33")),
    ("node_forward_comparison", ("solvesOn", "nodeFlowRadius", "29 / 2")),
    ("multi_join_gluing", ("profileField", "Icc 2 3", "w 0 3")),
    ("multi_join_error", ("2000000", "4000000000000", "multiResidual")),
    ("multi_join_unique", ("∃!", "nodeBox", "outerNodeBox", "multiResidual")),
    ("multi_join_candidate_error", ("2000000", "arcValue", "nodeCenter", "24")),
    ("multi_join_jacobian", ("HasFDerivAt", "multiResidual", "prod")),
    ("multi_join_block_solve", ("∃!", "2000000", "4000000000000")),
    ("multi_join_tangent", ("HasFDerivAt", "∃!", "fderiv")),
    ("multi_join_center_defect", ("arcRight", "4000000000000", "25")),
    ("upstream_residual_bound", ("firstJoinResidual", "nodeCenter", "13 / 10 ^ 27")),
    ("upstream_reentry", ("outerNode", "2 / 10 ^ 14", "2 / 10 ^ 13", "arcRight")),
    ("base_upstream_certificate", ("∃", "UpstreamControl", "∀ p ∈", "firstJoinResidual", "w 0 4", "d.tail 0 p")),
    ("actual_fast_nodes", ("fastPhysical", "outerNode", "G ^ 3", "fastInput")),
    ("node_backward_growth", ("240000", "unitSegment")),
    ("fast_step_error", ("fastPhysical", "Real.exp", "10 ^ 9", "R ^ 2")),
    ("upstream_continuation", ("Icc 3 4", "w 0 4", "firstJoinRoot", "outerNode")),
    ("tail_linearization", ("burntRadius", "HasFDerivAt", "fderiv", "tailErrorGain"))):
    assert all(word in checked_type(log, name) for word in words)
compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(set(compiled)) == len(compiled) == 61
assert set(compiled) == {p for p in sources if p.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
for name in ("burnt_path_increments", "linearTail_deriv", "linearTail_bounded", "tail_nonlinear_lip",
             "tail_pair_linear_error", "tail_linearization", "base_tail_block", "roundedBlockProjection_mem",
             "base_cutoff_species", "block_matching_iff", "unit_flow", "unit_flow_differential",
             "unit_linear_flow", "firstBlockReference_deriv", "firstBlock_species",
             "base_first_forward_block", "base_first_block_spread",
             "node_center_rounding", "baseField_derivatives_on", "hot_block_species", "signed_node_flows", "node_back_separation", "node_back_jacobian_lower", "node_round_trip", "base_first_join_data", "first_join_derivative", "first_join_right_inverse", "first_join_root_spec", "first_join_unique", "first_join_root_derivative", "first_join_gluing", "first_join_species", "first_join_tangent",
             "archived_arc_right_rounding", "archived_arc_covers", "archived_arc_chord_error", "arc_chord_constants",
             "shifted_matrix_bound", "node_forward_comparison", "arc_gain", "arc_forward_lip", "arc_backward_separation",
             "matched_nodes_size", "multi_join_eliminate", "multi_join_unique", "multi_join_error", "multi_join_tangent",
             "multi_join_candidate_error", "multi_join_gluing", "multi_join_jacobian", "multi_join_block_solve",
             "multi_join_species", "multi_join_center_defect",
             "base_first_forward_block_with_cutoff", "base_mode_separation", "fast_coefficients", "fast_amplitude_linear", "fast_cutoff_error", "modal_predictor_ode", "modal_predictor_bound", "fast_physical_linear", "fast_physical_bound", "field_quadratic_at", "node_backward_growth", "base_upstream_data", "upstream_predictor_error", "upstream_residual_bound", "upstream_reentry", "fast_step_error", "actual_fast_nodes", "upstream_continuation", "continued_species", "base_upstream_certificate"):
    assert f"HopfSpec.{name}' depends on axioms:" in log
summary = re.search(r"^Checked (\d+) named project declarations\..+$", log, re.M)
assert int(summary[1]) > 535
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
print("Verified 61 modules, no warnings, no placeholders, same frozen statement and model.")
print("Verified frozen statement, previous types, same tail over the whole box, fast projection, upstream residual, reentry, gluing, species, hashes and ZIP contents.")
