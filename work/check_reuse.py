from pathlib import Path
import os
import re
import shutil
import subprocess
import sys

work = Path(__file__).resolve().parent
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
packages = formal / ".lake/packages"
mathlib = packages / "mathlib"
lean = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
overlay = Path("C:/Users/Charming/Documents/Codex/2026-11-25/za/work/toolchain/overlay/.lake/build/lib/lean")
local = work / "reuse-lib"
local.mkdir(exist_ok=True)
libs = [local, overlay, *sorted(packages.glob("*/.lake/build/lib/lean"))]
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libs)), LEAN_NUM_THREADS="2")
ordered = {}

def imports(path):
    # Strip nested Lean block comments so module names in examples are ignored.
    content = path.read_text(encoding="utf-8-sig")
    while re.search(r"/-(?:(?!/-|-/)[\s\S])*?-/", content):
        content = re.sub(r"/-(?:(?!/-|-/)[\s\S])*?-/", "", content)
    return re.findall(r"^import\s+(Mathlib[\w.]+)", content, re.M)

def collect(module):
    part = Path(*module.split("."))
    if module in ordered or any((lib / part.with_suffix(".olean")).is_file() for lib in libs):
        return
    source = mathlib / part.with_suffix(".lean")
    for dependency in imports(source):
        collect(dependency)
    ordered[module] = (source, local / part.with_suffix(".olean"))

probe = work / "ProofReuseCheck.lean"
for module in imports(probe):
    collect(module)
print(f"{len(ordered)} upstream modules to rebuild locally", flush=True)
# Lean resolves a top-level module prefix from a single tree. The existing
# read-only binaries stay in place; the new tree shadows only missing modules.
for binary in (overlay / "Mathlib").rglob("*.olean"):
    target = local / binary.relative_to(overlay)
    if not target.exists():
        target.parent.mkdir(parents=True, exist_ok=True)
        os.link(binary, target)
for source_lib in sorted(packages.glob("mathlib/.lake/build/lib/lean")):
    for binary in (source_lib / "Mathlib").rglob("*.olean"):
        target = local / binary.relative_to(source_lib)
        if not target.exists():
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(binary, target)
for module, (source, target) in ordered.items():
    target.parent.mkdir(parents=True, exist_ok=True)
    print(module, flush=True)
    subprocess.run([lean, f"--root={mathlib}", "-o", target, source], env=env, check=True)
result = subprocess.run([lean, probe], env=env, capture_output=True, encoding="utf-8")
log = result.stdout + result.stderr
(work / "ProofReuseCheck.log").write_text(log, encoding="utf-8")
for line in log.splitlines():
    if "depends on axioms" in line or "error:" in line:
        print(line.encode("ascii", "backslashreplace").decode("ascii"))
sys.exit(result.returncode)
