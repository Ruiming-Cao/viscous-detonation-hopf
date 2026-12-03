"""Build the eight unchanged Lean group proofs concurrently, then their aggregate."""
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from hashlib import sha256
from pathlib import Path
import os
import subprocess

ROOT=Path(__file__).resolve().parents[1]
WORK=ROOT/"work"
BUILD=WORK/"round2f-budget64-build"
CACHE=WORK/"center-certificate-build"
FORMAL=Path("E:/Articles/Nonlinear dynamic mechanisms in a RDC/formal")
LEAN=FORMAL/"tooling/lean-4.19.0-windows/bin/lean.exe"
GROUPS=[f"TransitionBudget64Rows{i}" for i in range(8)]
PINS={"round2d-A.f64le":"c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad",
      "round2d-radii.f64le":"2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf"}


def compile_module(name, env):
    src=ROOT/"outputs"/(name+".lean")
    before=sha256(src.read_bytes()).hexdigest()
    cmd=[LEAN,"-j","1","--root=outputs","-o",BUILD/(name+".olean"),src]
    print(datetime.now().isoformat(timespec="seconds"),name,"started",flush=True)
    run=subprocess.run(cmd,cwd=ROOT,env=env,capture_output=True,encoding="utf-8")
    output=run.stdout+run.stderr
    summary=f"{name}.lean sha256={before} exit={run.returncode}\n"+output
    (BUILD/(name+".log")).write_text(summary,encoding="utf-8")
    if run.returncode or any(term in output for term in ("warning:","sorryAx","ofReduceBool","Lean.trustCompiler")):
        raise RuntimeError(summary)
    if before!=sha256(src.read_bytes()).hexdigest():
        raise RuntimeError(f"Source changed during {name} build")
    print(datetime.now().isoformat(timespec="seconds"),name,"verified",flush=True)
    return summary


def main():
    BUILD.mkdir(exist_ok=True)
    libs=[BUILD,WORK/"round2f-budget-build",CACHE,WORK/"hopf-verified-wt6w3kpx",WORK/"reuse-lib",
          *sorted((FORMAL/".lake/packages").glob("*/.lake/build/lib/lean"))]
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,libs)))
    log=[subprocess.check_output([LEAN,"--version"],text=True)]
    for f,pin in PINS.items():
        assert sha256((WORK/f).read_bytes()).hexdigest()==pin
        log.append(f"{f} sha256={pin}\n")
    log.append(compile_module("TransitionBudget64Arithmetic",env))
    with ThreadPoolExecutor(max_workers=8) as pool:
        log.extend(pool.map(lambda n:compile_module(n,env),GROUPS))
    log.append(compile_module("TransitionBudget64Checked",env))
    # Query each group declaration as well as the aggregate without editing their sources.
    audit=BUILD/"BudgetAxiomAudit.lean"
    audit.write_text("import TransitionBudget64Checked\n"+"".join(
        f"#print axioms HopfSpec.TransitionBudget64.budgetGroup{i}\n" for i in range(8))+
        "#print axioms HopfSpec.TransitionBudget64.budget_checked\n",encoding="utf-8")
    read=subprocess.run([LEAN,"-j","1",audit],cwd=ROOT,env=env,capture_output=True,encoding="utf-8")
    report=read.stdout+read.stderr
    assert read.returncode==0 and len(report.splitlines())==9
    for line in report.splitlines():
        if line.endswith("does not depend on any axioms"):
            continue
        assert "depends on axioms: [" in line
        names=line.split("[")[-1].strip().rstrip("]").split(", ")
        assert set(names)<= {"propext","Classical.choice","Quot.sound"}
    log.append(report)
    (WORK/"round2f-budget64-kernel.log").write_text("".join(log),encoding="utf-8")
    print("COMPLETE",BUILD,flush=True)


if __name__=="__main__":
    main()

