"""Recompile the left boundary estimates and audit the physical matching criterion."""
from pathlib import Path
import runpy

WORK = Path(__file__).resolve().parent
base = runpy.run_path(str(WORK / "check-round2i.py"))
DATA = {}
PIN = "e353b41a3f6e8513f261cc52c885fd66096b16c1b42865d7689fd591d83cdcde"
AUDIT = {
    "Round2pSplit": ["MixedReport.graphAndJumps_split", "MixedReport.frozenMap_injectLeft",
                     "MixedReport.systemRemainder_split", "MixedReport.differentiableAt_graphAndJumps"],
    "Round2pCenter": ["MixedReport.abs_frozen_left", "MixedReport.norm_left_center",
                      "MixedReport.system_center_from_jumps", "MixedReport.system_matching_of_jump_center"],
    "Round2pLeftSecant": ["LeftFrame.physicalPath_diff", "LeftFrame.left_trace_lip"],
    "Round2pLeftNode": ["LeftFrame.first_label_distance", "LeftFrame.left_correction_diff"],
    "Round2pLeftIncrement": ["LeftFrame.left_correction_weighted_diff"],
    "Round2pLeftSmooth": ["LeftFrame.left_graph_differentiable", "LeftFrame.left_graph_differentiable_open"],
    "Round2pMatching": ["MixedReport.norm_left_increment", "MixedReport.matching_of_jump_bounds"],
    "Round2pToZero": ["MixedReport.physical_closure_to_zero"],
    "Round2pFour": ["MixedReport.jumpRemainder_four"],
    "Round2pSegmentRegular": ["MixedReport.first672_regular", "MixedReport.segments_regular_of_last_four"],
    "Round2pPhysical": ["MixedReport.matching_from_last_four"],
}

if __name__ == "__main__":
    frozen = {}
    for r in ("2j", "2k", "2l", "2m", "2n", "2o"):
        frozen.update(runpy.run_path(str(WORK / f"check-round{r}.py"))["DATA"])
    base["main"](round_id="2p", parent_id="2o", pinned=PIN,
                 inherited=[WORK / f"round{r}-kernel" for r in ("2n","2m","2l","2k","2j","2i","2h")],
                 extra_data=frozen | DATA, audit_decls=AUDIT)
