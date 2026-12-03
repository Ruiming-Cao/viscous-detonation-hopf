"""Replay the polynomial certificates, physical comparison and their transitive audit."""
from pathlib import Path
import hashlib
import os
import re
import runpy
import subprocess
import sys

w = Path(__file__).resolve().parent
out = w.parent/"outputs"
build = w/"round2s-kernel"
build.mkdir(exist_ok=True)
tail = runpy.run_path(str(w/"run-remaining-tail.py"))
base, digest = tail["BASE"], tail["digest"]
parent = w/"round2r-kernel/audit.log"
if digest(parent) != "0429f2a52dc38c72588a46e899e92de2b955011b698776251775fd4526d1d44a":
    raise ValueError("2r audit changed")
roots = [w/"round2s-poly", w/"round2s-extra", w/"round2s-build", w/"round2s-red", out]
env = tail["environment"]()
env["LEAN_PATH"] = os.pathsep.join(map(str,[build, w/"round2r-kernel", w/"round2q-row-kernel",
    w/"round2q-kernel",w/"round2q-row-proofs",w/"round2p-kernel",env["LEAN_PATH"]]))

def source(n):
    return next(d/(n+".lean") for d in roots if (d/(n+".lean")).is_file())

def run(n):
    src = source(n)
    deps = re.findall(r"^import (Round2s\w+)\s*$",src.read_text(encoding="utf8"),re.M)
    key = hashlib.sha256((digest(parent)+digest(src)+
          "".join(digest(build/(dep+".olean")) for dep in deps)).encode()).hexdigest()
    log, artifact = build/(n+".log"),build/(n+".olean")
    if artifact.is_file() and log.is_file() and log.read_text(encoding="utf8").startswith(
          f"key={key} olean={digest(artifact)} exit=0\n"):
        return
    result = subprocess.run([base["LEAN"],"-j","1","--root="+str(src.parent),"-o",artifact,src],
                            cwd=src.parent,env=env,capture_output=True,encoding="utf8")
    msg = result.stdout+result.stderr
    if result.returncode:
        log.write_text(msg,encoding="utf8")
        raise RuntimeError(msg)
    base["validate"](msg)
    log.write_text(f"key={key} olean={digest(artifact)} exit=0\n{msg}",encoding="utf8")
    print(n, "verified",flush=True)

def audit():
    groups = {
        "Round2sPolyCore": ["ColdPoly.val_diff_deriv","ColdPoly.val_l1"],
        **{f"Round2sPoly{i}":[f"ColdPoly.checked{i}"] for i in (1,2,3)},
        "Round2sNodes": ["Round2sNodes.entry_sound","Round2sNodes.exit_sound_at"],
        "Round2sPolyNodes": ["ColdPoly.tail_checked","ColdPoly.tail_nodes"],
        "Round2sCold": ["VolumeFlow.Cold.last_two_cold","VolumeFlow.Cold.locally_polynomial",
                       "VolumeFlow.Cold.sum_conserved"],
        "Round2sRate": ["RateAudit.calibrated_rate"],
        "Round2sRateEffect": ["RateAudit.rate_field_error"],
        "Round2sColdComparison": ["VolumeFlow.cold_defect","VolumeFlow.cold_endpoint"],
        "Round2sPolySound": ["ColdPoly.point_deriv","ColdPoly.point_endpoint","ColdPoly.point_bounds",
                             "ColdPoly.point_residual"],
        "Round2sPhysical": ["MixedReport.last_three_jumps","MixedReport.orbit_from_first_jump"],
        "Round2sHotLip": ["VolumeFlow.actual_physical_window","VolumeFlow.physical_lip64",
                          "VolumeFlow.hot_endpoint"],
        "Round2sPhysicalRate": ["RateAudit.sharp_ignition","RateAudit.physical_rate_difference",
                                "RateAudit.physical_rate_error","RateAudit.gronwall_quarter"],
        "Round2sHotRate": ["VolumeFlow.hot_fitted_defect"],
        "Round2sIgnitionFit": ["IgnitionFit.decreasing_gap","IgnitionFit.along_temperature"],
        "Round2sFirst": ["MixedReport.first_jump_of_residual"],
    }
    centers = w/"round2f-centers.f64le"
    assert digest(centers) == "603a6e7bace502c2ca03f4a6b3ff6a9343212f3a53c3f9faa38065a0e38bb47a"
    lines = [f"{parent.name} sha256={digest(parent)}",f"{centers.name} sha256={digest(centers)}"]
    for module in groups:
        run(module)
        lines.append(f"{module} source={digest(source(module))} olean={digest(build/(module+'.olean'))}")
    declarations = ["HopfSpec."+d for names in groups.values() for d in names]
    query = build/"Audit.lean"
    query.write_text("".join("import "+n+"\n" for n in groups) +
                     "".join("#print axioms "+d+"\n" for d in declarations),encoding="utf8")
    result = subprocess.run([base["LEAN"],"-j","1","--root="+str(build),query],env=env,cwd=build,
                            capture_output=True,encoding="utf8")
    text = result.stdout+result.stderr
    if result.returncode:
        raise RuntimeError(text)
    base["validate"](text)
    for d in declarations:
        match = re.search(rf"^'{re.escape(d)}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)\s*$",
                          text,re.M)
        assert match and (not match[1] or set(match[1].split(", ")) <= tail["ALLOWED"]), d
    log = build/"audit.log"
    log.write_text("\n".join([*lines,text]),encoding="utf8")
    print(f"{len(groups)} modules, {len(declarations)} declarations; sha256={digest(log)}")

if __name__ == "__main__":
    if not sys.argv[1:] or sys.argv[1:]==["--audit"]:
        audit()
    else:
        for module in sys.argv[1:]:
            run(module)
