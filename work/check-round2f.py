"""Recompile the transition certificates against the checked round 2e environment."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import os
from pathlib import Path
import re
import subprocess
from tempfile import mkdtemp

WORK = Path(__file__).resolve().parent
ROOT = WORK.parent
OUT = ROOT / "outputs"
FORMAL = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
LEAN = FORMAL / "tooling/lean-4.19.0-windows/bin/lean.exe"
DATA = {
    "round2d-A.f64le": "c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad",
    "round2d-radii.f64le": "2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf",
    "round2f-centers.f64le": "603a6e7bace502c2ca03f4a6b3ff6a9343212f3a53c3f9faa38065a0e38bb47a",
    "round2f-blocks.f64le": "6349b4ac5a5ee1740e0fd931f447f900956d1c876f5b6e6c70dac4f6f519fdff",
}


def validate(output):
    if any(x in output for x in ["error:", "warning:", "sorryAx", "ofReduceBool", "Lean.trustCompiler"]):
        raise RuntimeError(output)
    for decl, axioms in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", output):
        if not {a.strip() for a in axioms.split(",")} <= {"propext", "Quot.sound", "Classical.choice"}:
            raise RuntimeError(f"unexpected axiom for {decl}: {axioms}")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--jobs", type=int, default=6)
    parser.add_argument("--resume", type=Path)
    parser.add_argument("--modules", nargs="+", help="build a subset and its complete transition dependencies")
    args = parser.parse_args()
    build = args.resume.resolve() if args.resume else Path(mkdtemp(dir=WORK, prefix="round2f-kernel-"))
    if build.parent != WORK or not build.is_dir() or not build.name.startswith("round2f-kernel-"):
        raise ValueError("invalid audit directory")
    print(f"Build directory {build}", flush=True)
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [
        build, WORK / "round2e-gain-build", WORK / "round2d-kernel-vs3_mtoo",
        WORK / "center-certificate-build", WORK / "hopf-verified-wt6w3kpx", WORK / "reuse-lib",
        *sorted((FORMAL / ".lake/packages").glob("*/.lake/build/lib/lean"))])))
    report = [subprocess.check_output([LEAN, "--version"], text=True)]
    for name, expected in DATA.items():
        if sha256((WORK / name).read_bytes()).hexdigest() != expected:
            raise ValueError(f"input changed: {name}")
        report.append(f"{name} sha256={expected}\n")
    for previous in ["round2d-left-kernel.log", "round2e-left-kernel.log"]:
        old = (WORK / previous).read_text(encoding="utf-8")
        validate(old)
        for file, digest in re.findall(r"^(\w+\.lean) sha256=(\w+) exit=0$", old, re.M):
            if sha256((OUT / file).read_bytes()).hexdigest() != digest:
                raise ValueError(f"prerequisite source changed: {file}")
    sources = {p.stem: p for p in OUT.glob("Transition*.lean")}
    parents = {name: set(re.findall(r"^import (Transition\w+)\s*$", path.read_text(encoding="utf-8"), re.M))
               for name, path in sources.items()}
    needed = set(args.modules or sources.keys())
    while extra := {d for n in needed for d in parents[n]} - needed:
        needed.update(extra)

    def compile_module(name):
        src = sources[name]
        before = sha256(src.read_bytes()).hexdigest()
        artifact = build / (name + ".olean")
        log = build / (name + ".log")
        header = f"{src.name} sha256={before} exit=0\n"
        if args.resume and artifact.exists() and log.exists():
            cached = log.read_text(encoding="utf-8")
            if cached.startswith(header) and all((build / (p + ".olean")).stat().st_mtime_ns <=
                                                 artifact.stat().st_mtime_ns for p in parents[name]):
                validate(cached)
                return cached
        run = subprocess.run([LEAN, "-j", "1", "--root=outputs", "-o", artifact, src],
                             cwd=ROOT, env=env, capture_output=True, encoding="utf-8")
        output = run.stdout + run.stderr
        result = f"{src.name} sha256={before} exit={run.returncode}\n{output}"
        log.write_text(result, encoding="utf-8")
        if run.returncode:
            raise RuntimeError(result)
        validate(result)
        if sha256(src.read_bytes()).hexdigest() != before:
            raise RuntimeError(f"source changed while checking {name}")
        print(name, "OK", flush=True)
        return result

    done = set()
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while done != needed:
            ready = sorted(name for name in needed - done if parents[name] <= done)
            if not ready:
                raise ValueError("dependency cycle")
            report.extend(pool.map(compile_module, ready))
            done.update(ready)
    if args.modules:
        return
    final = "HopfSpec.TransitionMatching.first_416"
    if f"'{final}' depends on axioms:" not in "".join(report):
        raise RuntimeError(f"missing final theorem {final}")
    # The group lemmas use kernel reduction. Audit them individually as well.
    groups = [f"HopfSpec.{ns}.budgetGroup{i}" for ns in ("TransitionBudget", "TransitionBudget64")
              for i in range(8)]
    query = "import TransitionCombinedBatch\n" + "".join(f"#print axioms {g}\n" for g in groups)
    audit = subprocess.run([LEAN, "-j", "1", "--stdin"], cwd=ROOT, env=env, input=query,
                           capture_output=True, encoding="utf-8")
    result = audit.stdout + audit.stderr
    if audit.returncode or any(f"'{name}'" not in result for name in groups):
        raise RuntimeError(result)
    validate(result)
    report.append(result)
    (WORK / "round2f-left-kernel.log").write_text("".join(report), encoding="utf-8")
    print(f"Verified {len(done)} transition modules", flush=True)


if __name__ == "__main__":
    main()
