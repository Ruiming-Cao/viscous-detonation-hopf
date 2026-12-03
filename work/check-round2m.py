"""Check the physical endpoint certificates for arcs 487 through 504."""
from pathlib import Path
import runpy

WORK = Path(__file__).resolve().parent
base = runpy.run_path(str(WORK / "check-round2i.py"))
inherited_rounds = ("2l", "2k", "2j")
DATA = {
    "round2m-center-table.bin": "e54a2e639a4287e587c661e441862bb11074f0779d92f36b1e9788ed55186705",
    "round2m-center-stages.bin": "010f84bc352d37edc1bc7bf81cf2f9a11a8f7880bf9c5f74b0a0b237cdaa981a",
    "round2m-variation-table.bin": "3c08dbc00d2baa32749b63192f38fc634985ccb1d768a0cef419e1783cfde7e8",
    "round2m-variation-stages.bin": "7e2ad409f61ad71c67f1bf7d49ed488bfb25268257b9d83d685f69abb5f5598e",
    "round2m-squares.bin": "57cf441fbec272621b43f91d49d5ead0e714ec558b67aceb81f71f6e0c80c0ae",
}
AUDIT = {
    "Round2mSpecies": ["MixedReport.species_of_fresh_plane", "MixedReport.first_node_species"],
    "Round2mFresh": ["MixedReport.physical_fresh_endpoint", "MixedReport.last_node_in_box"],
    "Round2mBoundaryBudget": ["MixedReport.boundary_center", "MixedReport.scaled_boundary_increment",
                              "MixedReport.regular_with_boundary"],
    "Round2mClosure": ["MixedReport.frozenMap_closure", "MixedReport.assembled_matching_test"],
    "Round2mRegular": ["MixedReport.regular_matching_of_remainder"],
    "Round2mCertified": ["Round2mCertified.eighteen"],
    "Round2mResult": ["MixedReport.first505_center", "MixedReport.first505_derivative",
                      "MixedReport.first505_secant", "MixedReport.center_after_41",
                      "MixedReport.derivative_after_41", "MixedReport.secant_after_41",
                      "MixedReport.first505_weighted_secant", "MixedReport.first505_matching_test",
                      "MixedReport.first505_physical_matching_test"],
}

if __name__ == "__main__":
    frozen = {}
    for r in reversed(inherited_rounds):
        frozen.update(runpy.run_path(str(WORK / f"check-round{r}.py"))["DATA"])
    base["main"](round_id="2m", parent_id="2l",
                 pinned="b3de1ec1db0ccdeca96ae3a9f41666e3c9eba6f7d9a69c45ea40bdfddf58f5f6",
                 inherited=[WORK / f"round{r}-kernel" for r in ("2k", "2j", "2i", "2h")],
                 extra_data=frozen | DATA, audit_decls=AUDIT)
