from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
from shutil import copy2
from zipfile import ZipFile
import json
import re

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
project = out / "HopfSpec"
log_path = out / "HopfSpec-build.txt"
log = log_path.read_text(encoding="utf-8")
prior = (out / "HopfSpec-round09j-build.txt").read_text(encoding="utf-8")


def hashes(report):
    return dict((name, digest) for digest, name in
                re.findall(r"^([0-9a-f]{64})  (.+)$", report, re.M))


def signatures(report):
    return dict(re.findall(r"^(HopfSpec\.\w+)( [^\n]*(?:\n [^\n]*)*)", report, re.M))


old_sources, sources = hashes(prior), hashes(log)
new_modules = {"HopfSpec/" + s + ".lean" for s in ("ColdReverseField", "ColdReverseTaylor", "ColdReverseStep")}
assert set(sources) == set(old_sources) | new_modules
assert {p for p in old_sources if sources[p] != old_sources[p]} == {"HopfSpec/Audit.lean"}
old_sig, sig = signatures(prior), signatures(log)
assert len(old_sig) >= 159 and all(sig[k] == v for k, v in old_sig.items())
expected = {
    "reverse_box_interior": ["interior", "reverseColdBox"],
    "reverse_box_bounds": ["90 / 10 ^ 10", "25 / 10 ^ 10"],
    "reverse_input_small": ["reverseColdInput", "1 / 10 ^ 8"],
    "reverse_linear_apply": ["49377 / 2500", "623 / 2500"],
    "reverse_linear_bound": ["24 *", "reverseColdLinear"],
    "reverse_field_split": ["coldField", "reverseColdRemainder"],
    "reverse_remainder_bound": ["60 * r ^ 2", "r ≤ 1 / 1000"],
    "reverse_cold_run": ["∃ u", "solvesOn", "2 / 10 ^ 8"],
    "reverse_coefficient_bound": ["factorial", "reverseCoeff"],
    "reverse_polynomial_deriv": ["HasDerivAt", "reversePolynomial"],
    "reverse_taylor_enclosure": ["solvesOn", "reversePolynomial b 6", "12 / 10 ^ 16"],
    "reverse_polynomial_mono": ["Monotone", "reversePolynomial"],
    "reverse_endpoint_box": ["reverseColdBox", "12 / 10 ^ 16", "ReverseEndBox"],
    "reverse_chart_dist_le": ["dist", "freshChart"],
    "reverse_cold_certificate": ["∃ w", "ReverseColdCertificate"],
    "cold_first_reverse_family": ["∃ B", "∀ (c", "ReverseColdCertificate"],
    "reverse_flux_crossing": ["374 / 10 ^ 12", "376 / 10 ^ 12", "Set.Ioo", "w t 3 = j", "t = s"],
}
for name, fragments in expected.items():
    key = "HopfSpec." + name
    assert all(fragment in sig[key] for fragment in fragments), (name, sig[key])
    assert key + "' depends on axioms:" in log, name

# Inspect the expanded certificate as well as the signatures of its producers.
definition = re.search(r"^def HopfSpec\.ReverseColdCertificate\b.+?\n(?=HopfSpec\.reverse_box_interior)", log, re.M | re.S)
assert definition, "Missing expanded half-line certificate"
for term in ("ColdRun", "HasDerivWithinAt", "profileField", "Ici", "freshCoordinates",
             "ignitionTemp", "reversePolynomial", "12 / 10 ^ 16", "ReverseEndBox"):
    assert term in definition[0], term

compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(compiled) == len(set(compiled)) == 78
assert set(compiled) == {name for name in sources if name.endswith(".lean")}
assert not re.search(r"warning:|error:|sorryAx", log)
summary = re.search(r"^Checked (\d+) named project declarations\..+$", log, re.M)
assert int(summary[1]) > 685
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

# Check the endpoint and crossing margins independently using exact rational arithmetic.
def polynomial(value, distance):
    term = list(value)
    total = term.copy()
    for n in range(1, 7):
        x, e, j = term
        linear = (F(49377, 2500)*x + 4*e, F(623, 2500)*x + 20*e, 20*j)
        term = [distance*a/n for a in linear]
        total = [a+b for a, b in zip(total, term)]
    return total


sigma = F(37, 10**11)
corners = [[F(x, 10**10), F(e, 10**10), sigma] for x, e in ((-90, 21), (-86, 25))]
low, high = (polynomial(c, F(1, 100)) for c in corners)
eps = F(12, 10**16)
lower = [F(-10864, 10**12), F(2537, 10**12), F(451917, 10**15)]
upper = [F(-10356, 10**12), F(3028, 10**12), F(451921, 10**15)]
assert all(lo + eps <= a <= b <= hi - eps for lo, a, b, hi in zip(lower, low, high, upper))
assert polynomial(corners[0], F(81, 10**5))[2] > F(376, 10**12) + eps
assert polynomial(corners[1], F(53, 10**5))[2] < F(374, 10**12) - eps
# This comparison locates a reported numerical flux. It is independent of the proof.
candidate = json.loads((work / "base-phase-candidate.json").read_text(encoding="utf-8"), parse_float=F)
last = candidate["records"][-1]
assert last["left_length"] == 200 and last["right_length"] == 1
assert F(374, 10**12) <= last["right_state"][3] <= F(376, 10**12)
print("Verified rational endpoint and crossing margins for both corners.")
print(summary[0])
print(f"Verified {len(compiled)} modules and {len(old_sig)} earlier printed signatures.")
print(f"Verified {len(expected)} round 9k theorems and archive contents.")
print("ZIP SHA256", sha256(archive_path.read_bytes()).hexdigest())
