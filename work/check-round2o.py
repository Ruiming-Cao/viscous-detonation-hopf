"""Audit the common physical assembly and independent analytic certificates."""
from pathlib import Path
import runpy

WORK = Path(__file__).resolve().parent
base = runpy.run_path(str(WORK / "check-round2i.py"))
DATA = {}
AUDIT = {
    "Round2oAssembly": ["TailAssembly.center", "TailAssembly.variation"],
    "Round2oPerron": ["LeftFrame.left_boundary_perron", "LeftFrame.left_boundary_approx",
                      "LeftFrame.left_boundary_operator"],
    "Round2oFrozenDefect": ["LeftFrame.stableTest_defect", "LeftFrame.stableTest_norm"],
    "Round2oEigen": ["LeftFrame.frozen_eigen_defect"],
    "Round2oSharpLeft": ["LeftFrame.small_physical_tail", "LeftFrame.frozen_trace_cap",
                         "LeftFrame.frozen_center_trace_cap"],
    "Round2oLeftGains": ["FrozenMatching.left_gains"],
    "Round2oLeftCenterBudget": ["LeftFrame.left_trace_weighted", "LeftFrame.left_center_weighted"],
}

if __name__ == "__main__":
    frozen = {}
    for r in ("2j", "2k", "2l", "2m", "2n"):
        frozen.update(runpy.run_path(str(WORK / f"check-round{r}.py"))["DATA"])
    base["main"](round_id="2o", parent_id="2n",
                 pinned="9c918ef399f2a654a83a8be86e9b3b356dbb5bec15ef53bc42275420e410a06a",
                 inherited=[WORK / f"round{r}-kernel" for r in ("2m","2l","2k","2j","2i","2h")],
                 extra_data=frozen | DATA, audit_decls=AUDIT)
