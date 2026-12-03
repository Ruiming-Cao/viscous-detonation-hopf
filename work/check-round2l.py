"""Check the physical endpoint certificates for arcs 475 through 486."""
from pathlib import Path
import runpy

WORK = Path(__file__).resolve().parent
previous = runpy.run_path(str(WORK / "check-round2k.py"))
DATA = {
    "round2k-replay/manifest.json": "43b229bbaf1c1c77202c0f805db4f1757cbb33155288537f11775e7ed59a77a2",
    "round2l-center-stages.bin": "324e67e92ba9f252e03a7d7afd9f9fe3069eae1f56a767e1fb532e55535e86fe",
    "round2l-center-table.bin": "49ba1aa04aa581c2f5009e91e95dfa02f1190c38a5e0d20becebfd4e9c9bf5ba",
    "round2l-variation-stages.bin": "baebdf7fe63f0bea792b20fec7a976adb2ae827a6f137451c5c01083076cd230",
    "round2l-variation-table.bin": "5b86ea18f13e3d56359294fc3ea8b0b75bae5145dc4907f890db378b31aa7a28",
    "round2l-squares.bin": "0e59eb3d41248ea354e6057e18d0e31adaf72d0da0c36a480d5301e75e8b6c25",
}
AUDIT = {
    "Round2lCertified": ["Round2lCertified.twelve"],
    "Round2lResult": ["MixedReport.first487_center", "MixedReport.first487_derivative",
                      "MixedReport.first487_secant", "MixedReport.center_after_23",
                      "MixedReport.derivative_after_23", "MixedReport.secant_after_23"],
}

if __name__ == "__main__":
    previous["parent"]["base"]["main"](
        round_id="2l", parent_id="2k",
        pinned="094511820d3e7dcb40f50f2f1cddc2aa57bcbda27ddd37f252b21e5653ab5288",
        inherited=[WORK / f"round{name}-kernel" for name in ("2j","2i","2h")],
        extra_data=previous["parent"]["DATA"] | previous["DATA"] | DATA, audit_decls=AUDIT)
