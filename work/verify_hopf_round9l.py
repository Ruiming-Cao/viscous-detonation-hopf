"""Check the 9l Lean build, source archive, inherited types and rational enclosures."""
from fractions import Fraction as F
from hashlib import sha256
from math import ceil, floor
from pathlib import Path
import re
from zipfile import ZipFile

out = Path(__file__).resolve().parent.parent / "outputs"
project = out / "HopfSpec"
report_path = out / "HopfSpec-build.txt"
report = report_path.read_text(encoding="utf-8")
prior = (out / "HopfSpec-round09k-build.txt").read_text(encoding="utf-8")


def source_hashes(log):
    return {name: digest for digest, name in re.findall(r"^([0-9a-f]{64})  (.+)$", log, re.M)}


def signatures(log):
    return dict(re.findall(r"^(HopfSpec\.\w+)( (?!exit=)[^\n]*(?:\n [^\n]*)*)", log, re.M))


sources, previous = source_hashes(report), source_hashes(prior)
modules = {"HopfSpec/ColdMesh" + name + ".lean" for name in ("Estimates", "Batch", "Profile")}
assert sources.keys() == previous.keys() | modules
assert {p for p in previous if previous[p] != sources[p]} == {"HopfSpec/Audit.lean"}
compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", report, re.M)
assert len(compiled) == len(set(compiled)) == 81
assert set(compiled) == {p for p in sources if p.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", report)
clean = Path(re.search(r"^Project output \(empty at start\): (.+)$", report, re.M)[1])
assert all((clean / Path(name).with_suffix(".olean")).is_file() for name in compiled)
old_types, types = signatures(prior), signatures(report)
assert all(types[name] == value for name, value in old_types.items())
checks = {
    "reverse_cold_lipschitz": ["LipschitzOnWith 25", "1 / 1000"],
    "reverse_polynomial_move": ["reverseTaylorMove", "reversePolynomial"],
    "reverse_degree_six_defect": ["s ^ 6", "h ^ 6"],
    "cold_mesh_step_data": ["StepData", "StepBudget", "coldMeshSlope"],
    "cold_mesh_radius_bound": ["i ≤ 9", "6 / 10 ^ 12"],
    "cold_mesh_batch": ["∃ u", "u HopfSpec.reverseColdTime = x", "1 / 10", "i < 9", "coldMeshRadius"],
    "cold_mesh_predictor_bound": ["14 / 10 ^ 8", "coldMeshPath"],
    "cold_mesh_cover": ["∃ i < 9", "1 / 10"],
    "cold_mesh_extend_profile": ["ReverseColdCertificate", "∃ W", "ColdMeshExtension"],
    "cold_mesh_extended_family": ["∃ w W", "ReverseColdCertificate", "ColdMeshExtension"],
    "cold_mesh_endpoint_box": ["freshCoordinates", "59057", "54977", "13948", "17004", "2727", "2740"],
}
for name, terms in checks.items():
    full_name = "HopfSpec." + name
    assert all(t in types[full_name] for t in terms), (name, types[full_name])
    assert full_name + "' depends on axioms:" in report
definition = report.split("def HopfSpec.ColdMeshExtension", 1)[1].split("def HopfSpec.coldMeshRadius", 1)[0]
assert all(s in definition for s in ("EqOn", "Ici", "HasDerivWithinAt", "profileField",
                                     "2 / 10 ^ 7", "ignitionTemp", "coldMeshRadius", "6 / 10 ^ 12"))
summary = re.search(r"^Checked (\d+) named project declarations\..+$", report, re.M)[0]
assert set(re.search(r"\[(.*?)\]", summary)[1].split(", ")) == {"Quot.sound", "propext", "Classical.choice"}
archive_path = out / "HopfSpec-Lean.zip"
with ZipFile(archive_path) as archive:
    assert archive.testzip() is None
    assert set(archive.namelist()) == {"HopfSpec/" + p for p in sources} | {"HopfSpec/build-audit.txt"}
    assert archive.read("HopfSpec/build-audit.txt") == report_path.read_bytes()
    for name, digest in sources.items():
        data = (project / name).read_bytes()
        assert archive.read("HopfSpec/" + name) == data and sha256(data).hexdigest() == digest
        if name.endswith(".lean"):
            assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", data.decode(), re.M)

# The signed integer columns in the source represent units of 10^-15.
profile = (project / "HopfSpec/ColdMeshProfile.lean").read_text(encoding="utf-8")


def predictor(state):
    term = tuple(map(F, state))
    value = term
    for n in range(1, 7):
        x, e, j = term
        linear = (F(49377, 2500)*x + 4*e, F(623, 2500)*x + 20*e, 20*j)
        term = tuple(u/(100*n) for u in linear)
        value = tuple(a+b for a, b in zip(value, term))
    return value


def rounded_nodes(name, init, rounding):
    block = profile.split(f"private def {name} : ℕ → QVec", 1)[1].split("\n\n", 1)[0]
    recorded = [tuple(map(int, row)) for row in re.findall(r"=> qPoint \((-?\d+)\) (\d+) (\d+)", block)]
    assert len(recorded) == 11 and recorded[0] == init
    for before, after in zip(recorded, recorded[1:]):
        assert tuple(map(rounding, predictor(before))) == after
    return recorded[-1]


lo = rounded_nodes("lo", (-9000000, 2100000, 370000), floor)
hi = rounded_nodes("hiCorner", (-8600000, 2500000, 370000), ceil)
radius = F(12, 10**16)
for i in range(1, 10):
    radius = F(4, 3)*radius + F(1, 75*10**11)
    assert radius == F(12, 10**16)*F(4, 3)**i + F(1, 25*10**11)*(F(4, 3)**i-1)
    assert radius < F(6, 10**12)
for a, b, lower, upper in zip(lo, hi, (-59057, 13948, 2727), (-54977, 17004, 2740)):
    assert F(lower, 10**12) <= F(a, 10**15) - F(6, 10**12)
    assert F(b, 10**15) + F(6, 10**12) <= F(upper, 10**12)
print(summary)
print(f"Verified {len(compiled)} modules, {len(old_types)} inherited signatures and {len(checks)} 9l theorems.")
print(f"Verified the rounded predictor corners and nine error budgets. Final budget {radius}.")
print("ZIP SHA256", sha256(archive_path.read_bytes()).hexdigest())
