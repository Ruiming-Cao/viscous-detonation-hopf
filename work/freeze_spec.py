from datetime import datetime, timezone
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import tempfile
from zipfile import ZipFile, ZIP_DEFLATED

work = Path(__file__).resolve().parent
out = work.parent / "outputs"
project = out / "HopfSpec"
formal = Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
toolchain = formal / "tooling/lean-4.19.0-windows/bin/lean.exe"
packages = formal / ".lake/packages"
manifest = json.loads((formal / "lake-manifest.json").read_text(encoding="utf-8"))
manifest["name"] = "longitudinal_hopf_spec"
mathlib = next(p for p in manifest["packages"] if p["name"] == "mathlib")
configured_rev = mathlib["rev"]
assert configured_rev in (project / "lakefile.toml").read_text()
assert mathlib["url"] in (project / "lakefile.toml").read_text()
(project / "lake-manifest.json").write_text(
    json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
checkout = (packages / "mathlib").as_posix()
rev = subprocess.check_output(
    ["git", "-c", "safe.directory=" + checkout, "-C", checkout, "rev-parse", "HEAD"],
    text=True).strip()
assert rev == configured_rev, (rev, configured_rev)
version = subprocess.check_output([toolchain, "--version"], text=True).strip()
build = Path(tempfile.mkdtemp(prefix="hopf-verified-", dir=work))
libs = [build, work / "reuse-lib", *sorted(packages.glob("*/.lake/build/lib/lean"))]
env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, libs)))
log = [datetime.now(timezone.utc).isoformat(), version, f"mathlib HEAD: {rev}",
       f"Project output (empty at start): {build}",
       "Existing compiled dependencies used. Command template:",
       "lean --root=<project> -o <build>/<module>.olean <project>/<module>.lean"]
modules = ["HopfSpec/" + s for s in ("Model", "Spectrum", "Spaces", "Statement", "Checks",
           "StrongBranch", "Calibration", "RateSmooth", "BenchmarkCalibration",
           "IntervalBounds", "MatrixBounds", "TaylorBounds", "BenchmarkBounds",
           "ODEEnclosure", "ODEMesh", "ProfileFlow", "ODEMeshExample",
           "ProfileEnds", "TailContinuation", "FreshTail", "FreshManifold",
           "FreshPhysical", "BurntModes", "PerronKernel", "PerronGraph",
           "BurntCoordinates", "TailGraphComparison", "BurntTail", "BurntSpectralBounds",
           "BurntChartBounds", "BurntRemainder", "BurntUniformTail", "BurntTraceDerivative",
           "BurntResidualSmooth", "FourPointEstimate", "PerronDefect", "TraceRegularity",
           "BurntTraceIncrements", "BurntTraceTangent", "PhaseSection", "PhaseCrossing",
           "FiniteMatching", "ShootingCertificate", "LinearTailReference", "TailLinearError",
           "TailBlock", "UnitFlow", "UnitVariation", "FirstBlockField", "FirstBlock",
           "NodeCandidate", "ReversibleBlock", "FirstJoin", "CandidateArc", "NodePropagation", "MultiJoin", "FastMode", "ReverseGrowth", "Upstream",
           "FastWeight", "FastVariation", "SectionTangent", "FastSection", "CenterInput", "CenterGrowth", "CommonSection", "SectionArchive",
           "SlowSection", "SelectedSection", "ReducedSection", "ColdSlice", "DownstreamShooting", "DownstreamMatching",
           "ColdReverseField", "ColdReverseTaylor", "ColdReverseStep",
           "ColdMeshEstimates", "ColdMeshBatch", "ColdMeshProfile",
           "IgnitionMesh", "IgnitionTable", "IgnitionPassage",
           "PhasePolynomial", "PhaseTubeField", "PhaseTubeStep", "PhaseTubeData", "PhaseTubePassage",
           "LabelVariation", "PhaseSensitivity", "TubeJacobian", "TraceStep", "Audit")]
compiled_hashes = {}
for name in modules + ["HopfSpec"]:
    binary = build / (name + ".olean")
    binary.parent.mkdir(exist_ok=True, parents=True)
    src = project / (name + ".lean")
    compiled_hashes[src] = sha256(src.read_bytes()).hexdigest()
    result = subprocess.run([toolchain, f"--root={project}", "-o", binary, src],
                            cwd=project, env=env, capture_output=True)
    details = (result.stdout + result.stderr).decode("utf-8").strip()
    line = f"{src.relative_to(project).as_posix()} exit={result.returncode}"
    print(line, flush=True)
    log.extend([line, details] if details else [line])
    if result.returncode or not binary.is_file():
        print(details.encode("ascii", "backslashreplace").decode("ascii"), flush=True)
        raise SystemExit(1)
    if name == "HopfSpec/Audit":
        assert "named project declarations" in details
sources = sorted(project.rglob("*.lean")) + [
    project / name for name in ("lean-toolchain", "lakefile.toml", "lake-manifest.json")]
for src, digest in compiled_hashes.items():
    if sha256(src.read_bytes()).hexdigest() != digest:
        raise RuntimeError(f"Source changed while building. Recompile before publishing: {src}")
log.append("SHA256")
for file in sources:
    log.append(f"{sha256(file.read_bytes()).hexdigest()}  {file.relative_to(project).as_posix()}")
(out / "HopfSpec-build.txt").write_text("\n".join(log) + "\n", encoding="utf-8")
with ZipFile(out / "HopfSpec-Lean.zip", "w", compression=ZIP_DEFLATED) as archive:
    for file in sources:
        archive.write(file, str(Path("HopfSpec") / file.relative_to(project)))
    archive.write(out / "HopfSpec-build.txt", "HopfSpec/build-audit.txt")
with ZipFile(out / "HopfSpec-Lean.zip") as archive:
    assert archive.testzip() is None
    for file in sources:
        assert archive.read("HopfSpec/" + file.relative_to(project).as_posix()) == file.read_bytes()
