from pathlib import Path
import subprocess
import sys
import os

work = Path(__file__).resolve().parent
project = work.parent / "outputs/HopfSpec"
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
lean = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
build = work / "hopf-build"
build.mkdir(exist_ok=True)
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [build, work / "reuse-lib",
    *sorted((formal / ".lake/packages").glob("*/.lake/build/lib/lean"))])))
for module in sys.argv[1:]:
    dest = build / (module + ".olean")
    dest.parent.mkdir(parents=True, exist_ok=True)
    p = subprocess.run([lean, f"--root={project}", "-o", dest, project / (module + ".lean")],
                       cwd=project, env=env, capture_output=True)
    (dest.with_suffix(".log")).write_bytes(p.stdout+p.stderr)
    sys.stdout.buffer.write(p.stdout+p.stderr)
    if p.returncode:
        sys.exit(p.returncode)
    print("PASS", module, flush=True)
