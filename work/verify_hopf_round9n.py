"""Recheck round 9n against the frozen round 9m declarations and exact tube."""
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import re
from zipfile import ZipFile

from phase_tube import D, generate, render

out = Path(__file__).resolve().parents[1] / "outputs"
project = out / "HopfSpec"
current = out / "HopfSpec-build.txt"
baseline = out / "HopfSpec-round09m-phase-build.txt"


def hashes(log):
    return {name: digest for digest, name in
            re.findall(r"^([0-9a-f]{64})  (.+)$", log, re.M)}


def signatures(log):
    return dict(re.findall(r"^(HopfSpec(?:\.\w+)+)((?:\.\{[^}\n]+\})? (?!exit=)[^\n]*(?:\n [^\n]*)*)",
                           log, re.M))


def audit():
    rows = generate()
    assert len(rows) == 201
    assert (project / "HopfSpec/PhaseTubeData.lean").read_text(encoding="utf-8") == render(rows)
    for polys, entry, radius, _ in rows:
        assert 0 <= entry <= radius
        for poly in [*polys, []]:
            center = poly[0] if poly else 0
            spread = sum(map(abs, poly[1:])) + radius
            assert Fraction(-2, 5) <= Fraction(center - spread, D)
            assert Fraction(center + spread, D) <= Fraction(2, 5)
    for (left, _, radius, _), (right, entry, _, _) in zip(rows, rows[1:]):
        assert radius == entry and [sum(p) for p in left] == [p[0] for p in right]

    log = current.read_text(encoding="utf-8")
    old_log = baseline.read_text(encoding="utf-8")
    files, old = hashes(log), hashes(old_log)
    new_modules = {"HopfSpec/LabelVariation.lean", "HopfSpec/PhaseSensitivity.lean"}
    assert files.keys() - old.keys() == new_modules and old.keys() <= files.keys()
    assert {p for p in old if old[p] != files[p]} == {
        "HopfSpec/Audit.lean", "HopfSpec/PhaseTubePassage.lean", "HopfSpec/UnitVariation.lean"}
    built = re.findall(r"^(.+?\.lean) exit=0$", log, re.M)
    assert len(built) == 91 and set(built) == {p for p in files if p.endswith(".lean")}
    earlier = set()
    for name in built:
        source = (project / name).read_text(encoding="utf-8")
        for module in re.findall(r"^import (HopfSpec(?:\.\w+)+)$", source, re.M):
            assert module.replace(".", "/") + ".lean" in earlier, (name, module)
        earlier.add(name)
    assert not re.search(r"warning:|error:|sorryAx", log)
    sig, previous = signatures(log), signatures(old_log)
    assert all(sig[n] == s for n, s in previous.items())
    public = {"HopfSpec.unit_linear_flow_bound", "HopfSpec.quadratic_remainder_on",
              "HopfSpec.PhaseTube.bounded_physical_segment"}
    for module in new_modules:
        source = (project / module).read_text(encoding="utf-8")
        public.update("HopfSpec.PhaseTube." + n for n in re.findall(r"^theorem (\w+)", source, re.M))
    assert sig.keys() - previous.keys() == public
    assert all(f"'{n}' depends on axioms:" in log or f"'{n}' does not depend on any axioms" in log
               for n in public)
    main = sig["HopfSpec.PhaseTube.label_phase_differential"]
    for token in ("selectedBox", "inlet", "solvesOn", "scaledField", "HasFDerivWithinAt",
                  "phaseDerivative", "hitDerivative", "Function.Injective", "traceDerivative", "1 / 400"):
        assert token in main, token
    assert "Ioo" in sig["HopfSpec.PhaseTube.first_trace_box"]
    checked = re.search(r"^Checked (\d+) named project declarations\..+?\[(.+?)\]", log, re.M)
    assert int(checked[1]) > 836
    assert set(checked[2].split(", ")) == {"propext", "Quot.sound", "Classical.choice"}
    archive_path = out / "HopfSpec-Lean.zip"
    with ZipFile(archive_path) as archive:
        assert archive.testzip() is None
        assert set(archive.namelist()) == {"HopfSpec/" + p for p in files} | {"HopfSpec/build-audit.txt"}
        assert archive.read("HopfSpec/build-audit.txt") == current.read_bytes()
        for name, digest in files.items():
            data = (project / name).read_bytes()
            assert sha256(data).hexdigest() == digest and archive.read("HopfSpec/" + name) == data
            if name.endswith(".lean"):
                assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", data.decode("utf-8"), re.M)
    print(f"PASS: {len(rows)} rows, 804 coordinate bands, 200 joins; {len(previous)} inherited types, "
          f"{len(public)} new types; {len(built)} modules, {checked[1]} declarations")
    print("archive_sha256=" + sha256(archive_path.read_bytes()).hexdigest())


if __name__ == "__main__":
    audit()
