"""Audit the first four mixed-grid physical center and variational certificates."""
import runpy
from pathlib import Path

WORK = Path(__file__).resolve().parent
base = runpy.run_path(str(WORK / "check-round2i.py"))
DATA = {
    "round2j-center-table.bin": "093f92c09df279b7164878bb12e20e35187613c6bb52f9150993a5888efb1870",
    "round2j-center-stages.bin": "f92ebb5dea22e001ef59210240281d05ba48f99902973a8032bb4180f375fe6a",
    "round2j-variation-table.bin": "444a1561992ae974a8d6c77680ef10d8aadb7ef96525bce2c2526abe8011f1f4",
    "round2j-variation-stages.bin": "f3249111ff32449a36ecf5e2ecb9fb780da432596c605f57ca5105c8a0319e94",
    "round2j-squares.bin": "992fc1b57f050bb447e2db0c811f71ddf61ba8f23561f660388eac3c7cdab881",
    "round2i-lower-budget/traces/manifest.json": "3f9ff37e01a99217e408f8394f4ce17cdb9914eab9f43e48a58d5bf2d1f034a2",
}
AUDIT = {
    "Round2jEngine": ["Round2jEngine.base_verified", "Round2jEngine.dual_verified"],
    "Round2jChain": ["Round2jChain.center_report", "Round2jChain.derivative_report"],
    "Round2jCertified": ["Round2jCertified.four"],
    "Round2jResult": ["MixedReport.first468_center", "MixedReport.first468_derivative",
                      "MixedReport.center_after_four", "MixedReport.derivative_after_four"],
}

if __name__ == "__main__":
    base["main"](round_id="2j", parent_id="2i",
                 pinned="49da1929c1ccbe3890f4dcc6065e63d5885995596fa45ca233a8aa2889ea16dd",
                 inherited=[WORK / "round2h-kernel"], extra_data=DATA, audit_decls=AUDIT)
