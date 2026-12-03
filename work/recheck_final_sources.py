from datetime import datetime, timezone
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import re
from zipfile import ZipFile, ZIP_DEFLATED

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
project = out / "HopfSpec"
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
toolchain = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
packages = formal / ".lake/packages"
manifest = json.loads((formal / "lake-manifest.json").read_text(encoding="utf-8"))
manifest["name"] = "longitudinal_hopf_spec"
mathlib = next(p for p in manifest["packages"] if p["name"] == "mathlib")
configured_rev = mathlib["rev"]
assert configured_rev in (project / "lakefile.toml").read_text()
assert mathlib["url"] in (project / "lakefile.toml").read_text()
(project / "lake-manifest.json").write_text(
    json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
checkout = (packages / "mathlib").as_posix()
rev = subprocess.check_output(
    ["git", "-c", "safe.directory=" + checkout, "-C", checkout, "rev-parse", "HEAD"],
    text=True).strip()
assert rev == configured_rev, (rev, configured_rev)
version = subprocess.check_output([toolchain, "--version"], text=True).strip()
previous = (out / "HopfSpec-build.txt").read_text(encoding="utf-8")
old_hashes = {p: h for h, p in re.findall(r"^([0-9a-f]{64})  (.+)$", previous, re.M)}
build = Path(re.search(r"^Project output \(empty at start\): (.+)$", previous, re.M)[1])
assert build.parent == work and build.name.startswith("hopf-verified-")
assert version in previous and f"mathlib HEAD: {rev}" in previous
changed = ["HopfSpec/FirstJoin", "HopfSpec/Audit", "HopfSpec"]
log_head = previous.split(changed[0] + ".lean exit=0\n")[0]
assert len(re.findall(r"^.*\.lean exit=0$", log_head, re.M)) == 52
before = {p: sha256((project / p).read_bytes()).hexdigest() for p in old_hashes}
# A skipped source must predate the preceding compilation's completion.
start_ns = int(datetime.fromisoformat(previous.splitlines()[0]).timestamp() * 1e9)
for rel in re.findall(r"^(.*\.lean) exit=0$", log_head, re.M):
    src = project / rel
    binary = build / Path(rel).with_suffix(".olean")
    assert before[rel] == old_hashes[rel] and src.stat().st_mtime_ns < start_ns, rel
    assert binary.is_file()
    start_ns = binary.stat().st_mtime_ns
libs = [build, work / "reuse-lib", *sorted(packages.glob("*/.lake/build/lib/lean"))]
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libs)))
log = log_head.rstrip().splitlines()
log.append("Recompiled final FirstJoin, Audit and top-level sources in the same build directory.")
for name in changed:
    binary = build / (name + ".olean")
    binary.parent.mkdir(exist_ok=True, parents=True)
    src = project / (name + ".lean")
    result = subprocess.run([toolchain, f"--root={project}", "-o", binary, src],
                            cwd=project, env=env, capture_output=True)
    details = (result.stdout + result.stderr).decode("utf-8").strip()
    line = f"{src.relative_to(project).as_posix()} exit={result.returncode}"
    print(line, flush=True)
    log.extend([line, details] if details else [line])
    if result.returncode or not binary.is_file():
        print(details.encode("ascii", "backslashreplace").decode("ascii"), flush=True)
        raise SystemExit(1)
    if name == "HopfSpec/Audit":
        assert "named project declarations" in details
sources = sorted(project.rglob("*.lean")) + [
    project / name for name in ("lean-toolchain", "lakefile.toml", "lake-manifest.json")]
assert all(sha256((project / p).read_bytes()).hexdigest() == h for p,h in before.items())
log.append("SHA256")
for file in sources:
    log.append(f"{sha256(file.read_bytes()).hexdigest()}  {file.relative_to(project).as_posix()}")
(out / "HopfSpec-build.txt").write_text("\n".join(log) + "\n", encoding="utf-8")
with ZipFile(out / "HopfSpec-Lean.zip", "w", compression=ZIP_DEFLATED) as archive:
    for file in sources:
        archive.write(file, str(Path("HopfSpec") / file.relative_to(project)))
    archive.write(out / "HopfSpec-build.txt", "HopfSpec/build-audit.txt")
with ZipFile(out / "HopfSpec-Lean.zip") as archive:
    assert archive.testzip() is None
    for file in sources:
        assert archive.read("HopfSpec/" + file.relative_to(project).as_posix()) == file.read_bytes()
