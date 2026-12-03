"""Check the last four physical segments and the matched orbit."""
from pathlib import Path
import runpy

WORK = Path(__file__).resolve().parent
base = runpy.run_path(str(WORK / "check-round2i.py"))
DATA = {}
AUDIT = {
    "Round2qMesh": ["MixedReport.physical_quarter_connects", "MixedReport.mesh_of_connected_nodes", "MixedReport.matched_mesh"],
    "Round2qFresh": ["MixedReport.shifted_fresh_box", "MixedReport.shifted_fresh_endpoint"],
    "Round2qFlow": ["VolumeFlow.physical_unique", "VolumeFlow.open_derivative", "VolumeFlow.agrees_hot"],
    "Round2qFlowBox": ["VolumeFlow.invariant_box"],
    "Round2qFlowFaces": ["VolumeFlow.face_control"],
    "Round2qFlowLast": ["VolumeFlow.last_four_valid", "VolumeFlow.last_four_regular"],
    "Round2qRecenter": ["MixedReport.terminal_plane", "MixedReport.recentered_system_iff",
                         "MixedReport.four_action_recentered", "MixedReport.four_increment_recentered"],
    "Round2qTrial": ["MixedReport.four_increment_sub_trial", "MixedReport.final_step_identity",
                     "MixedReport.final_step_bound"],
    "Round2qOrbit": ["MixedReport.shifted_mesh", "MixedReport.terminalShift_small", "MixedReport.orbit_of_recentered_match"],
    "Round2qPhysical": ["MixedReport.right_valid", "MixedReport.right_connects", "MixedReport.orbit_of_budgets"],
    "Round2qDataSample": ["MixedReport.LastRow.peak_small"],
    "Round2qDataLastRow": ["MixedReport.LastRow.row2705"],
    "Round2qDataCore": ["MixedReport.LastRow.short_sound", "MixedReport.LastRow.apply_good"],
    "Round2qDataRows42": ["MixedReport.LastRow.batch42"],
    "Round2qBudget": ["MixedReport.orbit_of_enclosures"],
}

if __name__ == "__main__":
    frozen = {}
    for r in ("2j","2k","2l","2m","2n","2o","2p"):
        frozen.update(runpy.run_path(str(WORK / f"check-round{r}.py"))["DATA"])
    base["main"](round_id="2q", parent_id="2p",
                 pinned="86d78b7236e3761539c561269c4dbd7af26e2af492f983da8879b574038cc891",
                 inherited=[WORK / f"round{r}-kernel" for r in ("2o","2n","2m","2l","2k","2j","2i","2h")],
                 extra_data=frozen | DATA, audit_decls=AUDIT)
