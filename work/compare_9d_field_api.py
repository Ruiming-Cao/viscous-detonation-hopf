from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import os
import re
import subprocess

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
lean = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
old_and_new = ("HopfSpec-round09c-build.txt", "HopfSpec-build.txt")
api = ("baseField", "baseMatrix", "flowRadius", "base_rate_upper", "baseMatrix_bound",
       "base_remainder_lip", "baseField_zero", "baseField_lip", "baseField_smooth",
       "exp17_bound", "baseField_derivatives", "firstBlock_remainder", "firstBlock_species")
probe = work / "compare9d.lean"
probe.write_text("import HopfSpec.FirstBlockField\n" +
                 "".join(f"#check HopfSpec.{name}\n" for name in api), encoding="utf-8")
def check(log):
    previous = (out / log).read_text(encoding="utf-8")
    folder = Path(re.search(r"^Project output \(empty at start\): (.+)$", previous, re.M)[1])
    assert (folder / "HopfSpec/FirstBlockField.olean").is_file()
    dirs = [folder, work / "reuse-lib", *sorted((formal / ".lake/packages").glob("*/.lake/build/lib/lean"))]
    return subprocess.check_output([lean, probe], cwd=work, env=dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, dirs))))
with ThreadPoolExecutor(max_workers=2) as pool:
    old, new = pool.map(check, old_and_new)
assert old == new and all(("HopfSpec." + name).encode() in old for name in api)
print("All 13 previous field declaration types agree in the round 9c and 9d Lean environments.")
