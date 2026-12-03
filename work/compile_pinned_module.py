from pathlib import Path
import os
import subprocess
import sys

work = Path(__file__).resolve().parent
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
packages = formal / ".lake/packages"
source = packages / "mathlib"
cache = work / "reuse-lib"
lean = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [cache, *sorted(packages.glob("*/.lake/build/lib/lean"))])))
for mod in sys.argv[1:]:
    path = Path(*mod.split("."))
    subprocess.run([lean, f"--root={source}", "-o", cache / path.with_suffix(".olean"),
                    source / path.with_suffix(".lean")], env=env, check=True)
