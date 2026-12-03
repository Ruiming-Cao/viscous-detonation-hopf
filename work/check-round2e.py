"""Reproduce the frozen-block and derivative certificate on the audited round 2d base."""
import argparse
from hashlib import sha256
import os
from pathlib import Path
import re
import runpy


WORK = Path(__file__).resolve().parent
SOURCES = WORK.parent / "outputs"
GAIN = runpy.run_path(str(WORK / "check-round2e-gain.py"))
TRIAL = "e8f8dce4c2924a690fa52f522d1d19f41cf9f33092a86515ebcee392a615c1a7"


def verify_sources(report, build):
    names = []
    for name, digest in re.findall(r"^(\w+)\.lean sha256=([0-9a-f]{64}) exit=0$", report, re.M):
        if sha256((SOURCES / (name + ".lean")).read_bytes()).hexdigest() != digest:
            raise ValueError(f"source hash mismatch for {name}")
        if not (build / (name + ".olean")).is_file():
            raise FileNotFoundError(f"missing compiled {name}")
        names.append(name)
    if any(x in report for x in ("warning:", "error:", "sorryAx", "Lean.trustCompiler", "ofReduceBool")):
        raise ValueError("unexpected diagnostic or axiom")
    return names


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--rebuild-gain", action="store_true", help="repeat all 2708 integer row checks")
    parser.add_argument("--baseline", type=Path, default=WORK / "round2d-kernel-vs3_mtoo")
    args = parser.parse_args()
    baseline = args.baseline.resolve()
    earlier = (WORK / "round2d-left-kernel.log").read_text(encoding="utf-8")
    if "MatchingFrozenFirstBatch" not in verify_sources(earlier, baseline):
        raise ValueError("round 2d audit is incomplete")
    for name, expected in {**GAIN["PINS"], "round2e-trial-blocks.f64le": TRIAL}.items():
        if sha256((WORK / name).read_bytes()).hexdigest() != expected:
            raise ValueError(f"frozen data hash mismatch for {name}")
    if args.rebuild_gain:
        GAIN["main"]()
    report = (WORK / "round2e-gain-kernel.log").read_text(encoding="utf-8")
    build = GAIN["BUILD"]
    group_names = ["MatchingGainArithmetic", *GAIN["GROUPS"], "MatchingGainChecked"]
    if verify_sources(report, build) != group_names:
        raise ValueError("missing row-group check")
    libs = [build, baseline, GAIN["CACHE"], WORK / "hopf-verified-wt6w3kpx", WORK / "reuse-lib",
            *sorted((GAIN["FORMAL"] / ".lake/packages").glob("*/.lake/build/lib/lean"))]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libs)))
    report += f"round2e-trial-blocks.f64le sha256={TRIAL}\n"
    modules = ["MatchingTrialBlocks", "MatchingLocalVariation", "MatchingVariationAction",
               "MatchingFirstBatchDerivative"]
    for name in modules:
        report += GAIN["compile_module"](name, env)
    if verify_sources(report, build) != group_names + modules:
        raise ValueError("incomplete derivative check")
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    for inventory in re.findall(r"depends on axioms: \[([^\]]*)\]", report):
        if not {item.strip() for item in inventory.split(",")} <= allowed:
            raise ValueError(f"unexpected axiom in {inventory}")
    final = "HopfSpec.FrozenMatching.frozen_first_batch_center_and_derivative"
    if f"'{final}' depends on axioms:" not in report:
        raise ValueError("missing final theorem audit")
    (WORK / "round2e-left-kernel.log").write_text(report, encoding="utf-8")
    print("Verified 14 modules and the final theorem", flush=True)


if __name__ == "__main__":
    main()
