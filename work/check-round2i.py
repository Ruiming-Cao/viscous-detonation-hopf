"""Check the variational certificates using the pinned 2h kernel environment."""
import argparse
from hashlib import sha256
import os
from pathlib import Path
import re
import runpy
import subprocess
from tempfile import mkdtemp

WORK = Path(__file__).resolve().parent
previous = runpy.run_path(str(WORK / "check-round2h.py"))
OUT, ROOT, FORMAL, LEAN = (previous[k] for k in ("OUT", "ROOT", "FORMAL", "LEAN"))
validate = previous["prior"]["validate"]
DATA = {
    "round2i-671-dual.bin": "b6d554a1e09b4492ef42672efa7afe729e917ca4a3a0fd0bfe4e136792b1c5bb",
    "round2i-square-cache.bin": "95c69693a52a77a2315491c50a25f568d350baea670997bee735758a1b918159",
    "round2i-lower-budget/selected-center.txt": "100a86811a823c2e6038f3ce5485507bf9ada00d10e5cc927c1b0e5eb5ac457f",
    "round2i-lower-budget/selected-variation.txt": "9bdef63e97197bc9249d56d7fe71e5541df80d382c181a006d4b1fadd24e5f7c",
}
AUDIT = {
    "Round2iResult": ["PhysicalMatching.derivative_207","PhysicalMatching.mixed_derivative_207",
                      "PhysicalMatching.last_secant","PhysicalMatching.last_matching_correction",
                      "MixedReport.fits_all","MixedReport.mixed_center", "Round2iCertified.last_variation",
                      "Round2iCertified.passages","Round2iChain.final_report"],
    "Round2iIndexAudit": ["Round2iArc.first_transpose_disjoint"],
    "Round2iChecks": ["Round2iArc.checked_point", "Round2iArc.checked_tube"],
    "Round2iArcBounds": ["Round2iArc.strict", "Round2iArc.end_state", "Round2iArc.end_columns"],
    "Round2iCache": ["Round2iArc.cachedBase_eq", "Round2iArc.cachedDir_eq"],
    "Round2iScaledTail": ["PhysicalMatching.scaled208_center", "PhysicalMatching.scaled208_derivative"],
}


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def main(round_id="2i", parent_id="2h",
         pinned="3c6459cb3d7fcdddc9d87008ea3cb4c26859345e7781609705bce3f204e9ee2c",
         inherited=(), extra_data=None, audit_decls=None):
    parser = argparse.ArgumentParser()
    parser.add_argument("--modules", nargs="+")
    parser.add_argument("--fresh", action="store_true")
    args = parser.parse_args()
    build = Path(mkdtemp(dir=WORK, prefix=f"round{round_id}-kernel-")) if args.fresh else WORK / f"round{round_id}-kernel"
    build.mkdir(exist_ok=True)
    old = WORK / f"round{parent_id}-kernel"
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [
        build, old, *inherited, previous["OLD"], WORK / "round2f-kernel-p2t3n512", WORK / "round2e-gain-build",
        WORK / "round2d-kernel-vs3_mtoo", WORK / "center-certificate-build",
        WORK / "hopf-verified-wt6w3kpx", WORK / "reuse-lib",
        *sorted((FORMAL / ".lake/packages").glob("*/.lake/build/lib/lean"))])))
    prev = WORK / f"round{parent_id}-left-kernel.log"
    if digest(prev) != pinned:
        raise RuntimeError(f"the {parent_id} aggregate log does not match its recorded hash")
    old_report = prev.read_text(encoding="utf8")
    validate(old_report)
    for name, expected in re.findall(r"^(\w+\.lean) sha256=(\w+) exit=0$", old_report, re.M):
        if digest(OUT / name) != expected or not (old / Path(name).with_suffix(".olean")).is_file():
            raise RuntimeError(f"{parent_id} prerequisite mismatch: {name}")
    inputs = DATA | (extra_data or {})
    for name, expected in (previous["prior"]["DATA"] | previous["ARC_DATA"] | inputs).items():
        if digest(WORK / name) != expected:
            raise RuntimeError(f"frozen input mismatch: {name}")
    files = {p.stem:p for p in OUT.glob(f"Round{round_id}*.lean")}
    parents = {name:set(re.findall(r"^import (\w+)\s*$", p.read_text(encoding="utf8"), re.M)) & files.keys()
               for name,p in files.items()}
    target = set(args.modules or files)
    if not target or target - files.keys():
        raise ValueError(f"unknown or empty module selection: {target-files.keys()}")
    while more := {dep for n in target for dep in parents[n]}-target:
        target.update(more)
    reports = [subprocess.check_output([LEAN,"--version"],text=True), f"{prev.name} sha256={pinned}\n"]
    reports.extend(f"{name} sha256={expected}\n" for name,expected in inputs.items())
    done = set()
    while done != target:
        ready = sorted(n for n in target-done if parents[n] <= done)
        if not ready:
            raise RuntimeError("import cycle")
        for n in ready:
            path, artifact, log = files[n], build/(n+".olean"), build/(n+".log")
            fingerprint = digest(path)
            head = f"{path.name} sha256={fingerprint} exit=0\n"
            cached = log.read_text(encoding="utf8") if log.is_file() else ""
            deps = [build/(d+".olean") for d in parents[n]]
            if not (artifact.is_file() and cached.startswith(head) and
                    all(d.stat().st_mtime_ns <= artifact.stat().st_mtime_ns for d in deps)):
                run = subprocess.run([LEAN,"-j","1","--root=outputs","-o",artifact,path],
                                     cwd=ROOT,env=env,capture_output=True,encoding="utf8")
                cached = f"{path.name} sha256={fingerprint} exit={run.returncode}\n{run.stdout}{run.stderr}"
                log.write_text(cached,encoding="utf8")
                if run.returncode or digest(path) != fingerprint:
                    raise RuntimeError(cached)
            validate(cached)
            reports.append(cached)
            done.add(n)
    if not args.modules:
        declarations = AUDIT if audit_decls is None else audit_decls
        names = [f"HopfSpec.{decl}" for decls in declarations.values() for decl in decls]
        if not names:
            raise RuntimeError("final declarations have not yet been selected")
        query = "".join(f"import {module}\n" for module in declarations)
        query += "".join(f"#print axioms {name}\n" for name in names)
        run = subprocess.run([LEAN,"-j","1","--stdin"],cwd=ROOT,env=env,input=query,
                             capture_output=True,encoding="utf8")
        result = run.stdout + run.stderr
        if run.returncode or not set(names) <= set(re.findall(r"'([^']+)' depends on axioms:",result)):
            raise RuntimeError(result)
        validate(result)
        reports.append(result)
        (WORK/f"round{round_id}-left-kernel.log").write_text("".join(reports),encoding="utf8")
    print(f"Verified {len(target)} modules in {build}",flush=True)


if __name__ == "__main__":
    main()
