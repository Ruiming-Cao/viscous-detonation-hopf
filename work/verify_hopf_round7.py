from hashlib import sha256
from pathlib import Path
import re
from shutil import copy2
from zipfile import ZipFile

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
logfile = out / "HopfSpec-build.txt"
log = logfile.read_text(encoding="utf-8")
current = dict(re.findall(r"^([0-9a-f]{64})  (.+)$", log, re.M))
archive6 = (out / "HopfSpec-round06-build.txt").read_text(encoding="utf-8")
earlier = dict(re.findall(r"^([0-9a-f]{64})  (.+)$", archive6, re.M))
assert [f for h, f in earlier.items() if current.get(h) != f] == ["HopfSpec/Audit.lean"]
compile_lines = re.findall(r"^([^\r\n]+\.lean) exit=0$", log, re.M)
assert len(compile_lines) == len(set(compile_lines)) == 19
assert "warning:" not in log and "error:" not in log
assert "HopfSpec.profileEnergy_preprint_lt' depends on axioms:" in log
assert "HopfSpec.FinalStatement (p : ℝ → HopfSpec.Profile) : Prop" in log
audit = re.search(r"^Checked \d+ named project declarations\..+$", log, re.M)
assert audit
with ZipFile(out / "HopfSpec-Lean.zip") as archive:
    assert archive.testzip() is None
    assert archive.read("HopfSpec/build-audit.txt") == logfile.read_bytes()
    for digest, path in current.items():
        content = (out / "HopfSpec" / path).read_bytes()
        assert sha256(content).hexdigest() == digest
        assert archive.read("HopfSpec/" + path) == content
        if path.endswith(".lean"):
            assert re.search(r"\b(sorry|admit)\b", content.decode("utf-8")) is None
clean = Path(re.search(r"^Project output \(empty at start\): (.+)$", log, re.M)[1])
assert clean.parent == work
for path in compile_lines:
    rel = Path(path).with_suffix(".olean")
    dest = work / "hopf-build" / rel
    dest.parent.mkdir(parents=True, exist_ok=True)
    copy2(clean / rel, dest)
print(audit[0])
print("19 source units. No warnings. No sorry or admit. Archived hashes verified.")
print("Round 6 frozen model and statement hashes match. Incremental cache synchronized.")
