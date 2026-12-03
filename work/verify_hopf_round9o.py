"""Exact step budgets and build/archive integrity for round 9o."""
import re
from fractions import Fraction as Q
from hashlib import sha256
from zipfile import ZipFile

from verify_hopf_round9n import current, hashes, out, project, signatures


def product(x, y):
    a, k = x
    b, l = y
    return a*b, a*l+b*k


def add_bounds(x, y):
    return x[0]+y[0], x[1]+y[1]


def scale(k, x):
    return abs(k)*x[0], abs(k)*x[1]


def check_budgets():
    offset = Q(3, 5), 1
    volume = fuel = Q(8, 5), 1
    gamma, energy, heat = Q(1, 5), Q(623, 10000), Q(31, 50)
    momentum = scale(20, add_bounds(product(volume, offset),
                     scale(gamma, add_bounds(offset, scale(energy, offset)))))
    gas = add_bounds(add_bounds(scale(Q(1, 2), product(offset, offset)), offset),
                     add_bounds(scale(gamma*energy, offset), scale(heat, add_bounds(offset, offset))))
    energy_row = scale(20, product(volume, gas))
    flux = scale(20, product(product(volume, volume), offset))
    source = scale(120, product((Q(1, 16), Q(2, 5)), fuel))
    rows = [momentum, energy_row, flux, add_bounds(source, flux)]
    assert all(size <= 50 and lip <= 200 for size, lip in rows)
    width = Q(1, 1000)
    assert 50*width == Q(1, 20) and 1/(1-200*width) == Q(5, 4)
    assert Q(1, 400)+3*width == Q(11, 2000)
    assert (1-Q(1, 4))**3 == Q(27, 64) and (1+Q(1, 4))**3 == Q(125, 64)
    initial = [(Q(57, 100), Q(69, 100)), (Q(23, 100), Q(37, 100)),
               (Q(85, 100), Q(103, 100)), (Q(-1, 100), Q(14, 100))]
    fresh = [1, energy, 1, 0]
    for n in range(4):
        ranges = [(a-n*s, b+n*s) for (a, b), s in zip(initial, [Q(1, 100)]+[Q(1, 20)]*3)]
        if n < 3:
            assert all(max(abs(a-f), abs(b-f)) <= Q(9, 20) for (a, b), f in zip(ranges, fresh))
    assert ranges == [(Q(54, 100), Q(72, 100)), (Q(8, 100), Q(52, 100)),
                      (Q(70, 100), Q(118, 100)), (Q(-16, 100), Q(29, 100))]
    return rows, ranges


def audit():
    rows, ranges = check_budgets()
    log = current.read_text(encoding="utf-8")
    baseline = (out / "HopfSpec-round09n-build.txt").read_text(encoding="utf-8")
    files, old = hashes(log), hashes(baseline)
    new = {"HopfSpec/TubeJacobian.lean", "HopfSpec/TraceStep.lean"}
    assert files.keys() == old.keys() | new
    assert {p for p in old if old[p] != files[p]} == {"HopfSpec/Audit.lean"}
    built = re.findall(r"^(.+?\.lean) exit=0$", log, re.M)
    assert len(built) == 93 and set(built) == {p for p in files if p.endswith(".lean")}
    assert not re.search(r"warning:|error:|sorryAx", log)
    checked = re.search(r"^Checked (\d+) named project declarations\..+?\[(.+?)\]", log, re.M)
    assert int(checked[1]) > 878 and set(checked[2].split(", ")) == {"propext", "Quot.sound", "Classical.choice"}
    sig, prev = signatures(log), signatures(baseline)
    assert all(sig[n] == typ for n, typ in prev.items())
    ns = "HopfSpec.PhaseTube."
    public = {ns+n for file in new for n in re.findall(
        r"^theorem (\w+)", (project/file).read_text(encoding="utf-8"), re.M)}
    assert sig.keys()-prev.keys() == public
    assert all(re.search("'" + re.escape(n) + "' (depends on axioms:|does not depend on any axioms)", log)
               for n in public)
    for name, tokens in {
        "three_step_physical_extension": ["selectedBox", "11 / 2000", "solvesOn", "EqOn", "orbit", "stepNode 3", "stepFlow"],
        "step_nodes_differential": ["HasFDerivWithinAt", "selectedBox", "fderiv", "stepField", "stepNode", "solvesOn"],
        "three_step_endpoint_columns": ["1 / 400", "stepNode 3", "HasFDerivWithinAt", "27 / 64", "125 / 64"],
    }.items():
        assert all(t in sig[ns+name] for t in tokens), name
    earlier = set()
    for name in built:
        src = (project/name).read_text(encoding="utf-8")
        for module in re.findall(r"^import (HopfSpec(?:\.\w+)+)$", src, re.M):
            assert module.replace(".", "/") + ".lean" in earlier
        assert not re.search(r"\b(sorry|admit)\b|^\s*axiom\s", src, re.M)
        earlier.add(name)
    path = out / "HopfSpec-Lean.zip"
    with ZipFile(path) as archive:
        assert archive.testzip() is None
        assert set(archive.namelist()) == {"HopfSpec/"+p for p in files} | {"HopfSpec/build-audit.txt"}
        assert archive.read("HopfSpec/build-audit.txt") == current.read_bytes()
        for p, digest in files.items():
            data = (project/p).read_bytes()
            assert sha256(data).hexdigest() == digest and archive.read("HopfSpec/"+p) == data
    print(f"PASS: {len(rows)} row budgets, 3 steps, endpoint ranges {ranges}")
    print(f"{len(prev)} inherited signatures, {len(public)} new theorems, {len(built)} modules, {checked[1]} declarations")
    print("archive_sha256="+sha256(path.read_bytes()).hexdigest())


if __name__ == "__main__":
    audit()
