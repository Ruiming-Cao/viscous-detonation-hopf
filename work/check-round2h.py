"""Check the new physical shooting and Taylor modules against the audited 2g build."""
import argparse
from hashlib import sha256
import os
from pathlib import Path
import re
import runpy
import subprocess
from tempfile import mkdtemp

WORK = Path(__file__).resolve().parent
prior = runpy.run_path(str(WORK / "check-round2g.py"))
OUT, ROOT, FORMAL, LEAN = (prior[k] for k in ("OUT", "ROOT", "FORMAL", "LEAN"))
OLD = WORK / "round2g-kernel-d8mf7vja"
ARC_DATA = {
    "round2h-671-center.bin": "2611669255225e3baead68d5b8279a443d9f194b9c2fd7c4956e56d90e35c43e",
    "round2h-671-variation.bin": "e3517fd5c275c326be2a7023ab5174c942f6528f95478f482ce758db1cf1aa35",
    "round2h-671-variation-first.bin": "97c20405c92979f750292bd4ec84272f510ac47ff53042b03463ca8b5d94b5a1",
    "round2h-671-center-coeff.bin": "d90e5dfe4564e38c1fbc1395b3e4e19a853145934c253c132b0a17d695acbdd8",
    "round2h-671-variation-coeff.bin": "475aa46ce0b1661a0c9f6de63bfe21d469f4ba5ce1ff1dad27ddbca93ff1b9d3",
    "round2h-671-first-taylor.bin": "a5dda31210d6886a24c52d2d0716ca07e701f770c3f531f3294df95ce6f3b315",
    "round2h-671-all-taylor.bin": "af125f196dfa37684c83874a507985776b1f8406a2e077ddc259cb82a045f00c",
}
AUDIT = {
    "Round2hRemaining": ["PhysicalMatching.center_after_reuse","PhysicalMatching.derivative_after_reuse"],
    "Round2hLastCenter": [
        "PhysicalMatching.last_center_certified",
        "PhysicalMatching.last_center_strict",
        "PhysicalMatching.frozen_centers_do_not_match",
        "PhysicalMatching.center_with_remaining",
        "PhysicalMatching.physical_derivative",
        "Round2hTaylor.Arc671.passages",
        "PhysicalFlow.all_quarters_derivative",
    ],
    "Round2hPhysicalStep": ["Round2hTaylor.actual_jet_endpoint","PhysicalFlow.physical_jet"],
    "Round2hPhysicalCaps": ["PhysicalMatching.center_from_caps","PhysicalMatching.derivative_from_caps"],
    "Round2hTraceSumsChecked": ["Round2hTrace.center_sums","Round2hTrace.tangent_sums"],
    "Round2hTraceJacobian": ["Round2hTrace.physical_first_row", "Round2hTrace.transpose_incompatible"],
    "Round2hStrict671": ["Round2hStrict671.strict_check_of_cells", "Round2hStrict671.extrema_attained"],
}


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--modules", nargs="+")
    parser.add_argument("--fresh", action="store_true")
    args = parser.parse_args()
    build = Path(mkdtemp(dir=WORK, prefix="round2h-kernel-")) if args.fresh else WORK / "round2h-kernel"
    build.mkdir(exist_ok=True)
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, [
        build, OLD, WORK / "round2f-kernel-p2t3n512", WORK / "round2e-gain-build",
        WORK / "round2d-kernel-vs3_mtoo", WORK / "center-certificate-build",
        WORK / "hopf-verified-wt6w3kpx", WORK / "reuse-lib",
        *sorted((FORMAL / ".lake/packages").glob("*/.lake/build/lib/lean"))])))
    prev = WORK / "round2g-left-kernel.log"
    previous = prev.read_text(encoding="utf8")
    prior["validate"](previous)
    for file, expected in re.findall(r"^(\w+\.lean) sha256=(\w+) exit=0$", previous, re.M):
        if digest(OUT / file) != expected or not (OLD / Path(file).with_suffix(".olean")).is_file():
            raise RuntimeError(f"2g prerequisite mismatch: {file}")
    for file, expected in (prior["DATA"] | ARC_DATA).items():
        if digest(WORK / file) != expected:
            raise RuntimeError(f"frozen input mismatch: {file}")
    files = {p.stem:p for p in OUT.glob("Round2h*.lean")}
    parents = {n:set(re.findall(r"^import (\w+)\s*$", p.read_text(encoding="utf8"), re.M)) & files.keys()
               for n,p in files.items()}
    target = set(args.modules or files)
    if not target or target-files.keys():
        raise ValueError(f"unknown or empty target: {target-files.keys()}")
    while more := {q for n in target for q in parents[n]}-target:
        target.update(more)
    reports = [subprocess.check_output([LEAN,"--version"], text=True),f"{prev.name} sha256={digest(prev)}\n"]
    reports.extend(f"{file} sha256={expected}\n" for file, expected in ARC_DATA.items())
    done = set()
    while done != target:
        ready = sorted(n for n in target-done if parents[n] <= done)
        if not ready:
            raise RuntimeError("import cycle")
        for n in ready:
            path, artifact, log = files[n], build/(n+".olean"), build/(n+".log")
            fingerprint = digest(path)
            head = f"{path.name} sha256={fingerprint} exit=0\n"
            deps = [build/(d+".olean") for d in parents[n]]
            text = log.read_text(encoding="utf8") if log.exists() else ""
            if not (artifact.is_file() and text.startswith(head) and
                    all(d.stat().st_mtime_ns <= artifact.stat().st_mtime_ns for d in deps)):
                run = subprocess.run([LEAN,"-j","1","--root=outputs","-o",artifact,path],env=env,
                                     cwd=ROOT,capture_output=True,encoding="utf8")
                text = f"{path.name} sha256={fingerprint} exit={run.returncode}\n{run.stdout}{run.stderr}"
                log.write_text(text,encoding="utf8")
                if run.returncode or digest(path)!=fingerprint:
                    raise RuntimeError(text)
            prior["validate"](text)
            reports.append(text)
            done.add(n)
    if not args.modules:
        names = ["HopfSpec."+decl for decls in AUDIT.values() for decl in decls]
        query = "".join(f"import {module}\n" for module in AUDIT)
        query += "".join(f"#print axioms {name}\n" for name in names)
        audit = subprocess.run([LEAN,"-j","1","--stdin"], cwd=ROOT, env=env, input=query,
                               capture_output=True, encoding="utf8")
        result = audit.stdout + audit.stderr
        audited = set(re.findall(r"'([^']+)' depends on axioms:", result))
        if audit.returncode or not set(names) <= audited:
            raise RuntimeError(result)
        prior["validate"](result)
        reports.append(result)
        (WORK/"round2h-left-kernel.log").write_text("".join(reports),encoding="utf8")
    print(f"Verified {len(target)} modules in {build}",flush=True)


if __name__ == "__main__":
    main()
