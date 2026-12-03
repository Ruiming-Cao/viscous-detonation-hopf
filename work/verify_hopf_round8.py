from hashlib import sha256
from pathlib import Path
import re
from shutil import copy2
from zipfile import ZipFile

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
logfile = out / "HopfSpec-build.txt"
log = logfile.read_text(encoding="utf-8")
old = (out / "HopfSpec-round07-build.txt").read_text(encoding="utf-8")

def hashes(logtext):
    return {p: h for h, p in re.findall(r"^([0-9a-f]{64})  (.+)$", logtext, re.M)}

new_hashes, old_hashes = hashes(log), hashes(old)
assert {p for p in old_hashes if new_hashes.get(p) != old_hashes[p]} == {
    "HopfSpec/Audit.lean", "HopfSpec/ODEEnclosure.lean"
}
# The sole change to a previous mathematics module exports the verified
# invariant-ball lemma so the half-line continuation can reuse it.
ode = (out / "HopfSpec/HopfSpec/ODEEnclosure.lean").read_bytes()
before = ode.replace(b"\ntheorem picard_in_ball", b"\nprivate theorem picard_in_ball")
assert sha256(before).hexdigest() == old_hashes["HopfSpec/ODEEnclosure.lean"]
compiled = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(compiled) == len(set(compiled)) == 25
assert not re.search(r"warning:|error:", log)
for thm in ("burnt_spatial_roots", "fresh_stable_set_iff", "fresh_physical_tail"):
    assert f"HopfSpec.{thm}' depends on axioms:" in log
with ZipFile(out / "HopfSpec-Lean.zip") as z:
    assert z.testzip() is None
    assert z.read("HopfSpec/build-audit.txt") == logfile.read_bytes()
    for p, digest in new_hashes.items():
        content = (out / "HopfSpec" / p).read_bytes()
        assert sha256(content).hexdigest() == digest and z.read("HopfSpec/" + p) == content
        if p.endswith(".lean"):
            assert not re.search(r"\b(sorry|admit)\b", content.decode())
clean = Path(re.search(r"^Project output \(empty at start\): (.+)$", log, re.M)[1])
assert clean.parent == work
for f in compiled:
    rel = Path(f).with_suffix(".olean")
    dest = work / "hopf-build" / rel
    dest.parent.mkdir(parents=True, exist_ok=True)
    copy2(clean / rel, dest)
print(re.search(r"^Checked \d+ named project declarations\..+$", log, re.M)[0])
print("25 compiled units. No warnings or placeholders. Source archive verified.")
print("All prior mathematical content preserved. Incremental cache synchronized.")
