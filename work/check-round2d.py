"""Kernel reproduction of the 2708-row certificate with bounded parallelism."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import os
from pathlib import Path
import subprocess
from tempfile import mkdtemp

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / "work"
FORMAL = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
LEAN = FORMAL / "tooling/lean-4.19.0-windows/bin/lean.exe"
FROZEN = {
    "round2d-A.f64le": "c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad",
    "round2d-radii.f64le": "2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf",
}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--jobs", type=int, default=6)
    parser.add_argument("--resume", type=Path, help="reuse verified modules in a prior round2d build")
    args = parser.parse_args()
    build = args.resume.resolve() if args.resume else Path(mkdtemp(prefix="round2d-kernel-", dir=WORK))
    if build.parent != WORK or not build.name.startswith("round2d-kernel-") or not build.is_dir():
        raise ValueError("expected a round2d build directory in work")
    libs = [build, WORK / "center-certificate-build", WORK / "hopf-verified-wt6w3kpx",
            WORK / "reuse-lib", *sorted((FORMAL / ".lake/packages").glob("*/.lake/build/lib/lean"))]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libs)))

    def compile_module(name):
        src = ROOT / "outputs" / (name + ".lean")
        digest = sha256(src.read_bytes()).hexdigest()
        artifact = build / (name + ".olean")
        log = build / (name + ".log")
        if args.resume and artifact.exists() and log.exists():
            report = log.read_text(encoding="utf-8")
            imports = [line.split()[1] for line in src.read_text(encoding="utf-8").splitlines()
                       if line.startswith("import ")]
            deps = [next((d / (m + ".olean") for d in libs if (d / (m + ".olean")).exists()), None)
                    for m in imports]
            if (report.startswith(f"{name}.lean sha256={digest} exit=0\n")
                    and not any(s in report for s in ("warning:", "sorryAx", "ofReduceBool", "Lean.trustCompiler"))
                    and all(d is None or d.stat().st_mtime_ns <= artifact.stat().st_mtime_ns for d in deps)):
                return report
        run = subprocess.run([LEAN, "-j", "1", "--root=outputs", "-o", artifact, src],
                             cwd=ROOT, env=env, capture_output=True, encoding="utf-8")
        output = run.stdout + run.stderr
        report = f"{name}.lean sha256={digest} exit={run.returncode}\n" + output
        log.write_text(report, encoding="utf-8")
        if run.returncode or any(s in output for s in ("warning:", "sorryAx", "ofReduceBool", "Lean.trustCompiler")):
            raise RuntimeError(report)
        if sha256(src.read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"{name} changed during compilation")
        print(name, "OK", flush=True)
        return report

    reports = [subprocess.check_output([LEAN, "--version"], text=True)]
    for filename, digest in FROZEN.items():
        if sha256((WORK / filename).read_bytes()).hexdigest() != digest:
            raise ValueError(f"incorrect frozen input {filename}")
        reports.append(f"{filename} sha256={digest}\n")
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        reports.extend(pool.map(compile_module, ["MatchingFrozenData", "LeftArcWeightedBatch"]))
        reports.append(compile_module("MatchingInputCaps"))
        reports.extend(pool.map(compile_module, ["MatchingRowArithmetic", "MatchingRawCostBridge",
                                                 "MatchingFrozenProtected"]))
        groups = [f"MatchingRows{i}" for i in range(8)]
        reports.extend(pool.map(compile_module, groups + ["MatchingRowCheck"]))
    reports.append(compile_module("MatchingFrozenFirstBatch"))
    (WORK / "round2d-left-kernel.log").write_text("".join(reports), encoding="utf-8")


if __name__ == "__main__":
    main()
