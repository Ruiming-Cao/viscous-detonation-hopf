"""Verify the completed row replay and bind it to the actual physical orbit criterion."""
from hashlib import sha256
from pathlib import Path
import os
import re
import runpy
import subprocess

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
main = work / "round2q-kernel"
build = work / "round2q-row-kernel"
data = work / "round2q-row-proofs"
tail = runpy.run_path(str(work / "run-remaining-tail.py"))
base = tail["BASE"]
digest = tail["digest"]
aggregate = work / "round2q-left-kernel.log"
record = aggregate.read_text(encoding="utf8")
base["validate"](record)
if "'HopfSpec.MixedReport.orbit_of_enclosures' depends on axioms:" not in record:
    raise ValueError("Missing audited physical criterion")
lines = [f"{aggregate.name} sha256={digest(aggregate)}"]
for name, h in re.findall(r"^(Round2q\w+)\.lean sha256=(\w+) exit=0$",record,re.M):
    if digest(out / (name+".lean")) != h or not (main / (name+".olean")).is_file():
        raise ValueError(f"Physical parent changed: {name}")
deps = ["Round2qDataCore", "Round2qDataSample", "Round2qDataLastRow", "Round2qRecenter", "Round2qDataRows42"]
key = sha256(b"".join((main / (n+".log")).read_bytes() for n in deps)).hexdigest()
names = [f"Round2qDataRows{i:02}" for i in range(42)] + ["Round2qDataAll"]
for name in names:
    log = (build / (name+".log")).read_text(encoding="utf8")
    source = digest(data / (name+".lean"))
    if not log.startswith(f"{name}.lean sha256={source} exit=0\nprerequisites={key}\n"):
        raise ValueError(f"Unverified replay dependency: {name}")
    base["validate"](log)
    lines.append(f"{name} source={source} olean={digest(build/(name+'.olean'))}")
name = "Round2qDataOrbit"
src = data / (name+".lean")
env = tail["environment"]()
env["LEAN_PATH"] = os.pathsep.join(map(str,[build,main,work/"round2p-kernel",env["LEAN_PATH"]]))
r = subprocess.run([base["LEAN"],"-j","1","--root="+str(data),"-o",build/(name+".olean"),src],
                   env=env,cwd=data,capture_output=True,encoding="utf8")
msg = r.stdout+r.stderr
if r.returncode or "'HopfSpec.MixedReport.orbit_from_signed_jumps' depends on axioms:" not in msg:
    raise RuntimeError(msg)
base["validate"](msg)
lines.extend([f"{name} source={digest(src)} olean={digest(build/(name+'.olean'))}",msg])
target = work/"round2q-joined.log"
target.write_text("\n".join(lines),encoding="utf8")
print(f"Verified 2708 rows and physical orbit criterion; log sha256={digest(target)}")
