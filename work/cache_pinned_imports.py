"""Complete the existing local olean cache using only the locked mathlib sources."""
import os
import re
import subprocess
import sys
from pathlib import Path

work = Path(__file__).resolve().parent
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
packages = formal / ".lake/packages"
source = packages / "mathlib"
cache = work / "reuse-lib"
lean = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [cache, *sorted(packages.glob("*/.lake/build/lib/lean"))])))

def ensure(mod):
    rel = Path(*mod.split("."))
    out = cache / rel.with_suffix(".olean")
    if out.is_file():
        return
    src = source / rel.with_suffix(".lean")
    content = src.read_text(encoding="utf-8-sig")
    match = r"/-(?:(?!/-|-/)[\s\S])*?-/"
    while re.search(match, content):
        content = re.sub(match, "", content)
    for dep in re.findall(r"^import\s+(Mathlib[.\w]+)", content, re.M):
        ensure(dep)
    out.parent.mkdir(exist_ok=True, parents=True)
    print(mod, flush=True)
    subprocess.run([lean, f"--root={source}", "-o", out, src], env=env, check=True)

for module in sys.argv[1:]:
    ensure(module)
