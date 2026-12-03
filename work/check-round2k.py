"""Check the mixed-order certificates for physical arcs 468 through 474."""
from pathlib import Path
import runpy

WORK = Path(__file__).resolve().parent
parent = runpy.run_path(str(WORK / "check-round2j.py"))
DATA = {
    "round2k-center-table.bin": "161df564a580e68b4031039019108ea815d9cb54ac475f612bfd879a5a132cba",
    "round2k-center-stages.bin": "5f3b4a098b9a967b89984a1551883576c1115d51d6c7f47a0d6bfaa7d7ae0e02",
    "round2k-variation-table.bin": "c19e84956911f1f19c315d74f19e55ada0c4b660c59df46e25d862ef4d7dce11",
    "round2k-variation-stages.bin": "26f6ee582c66fda9aba4aadde02bbac6bd00dfc6c3466307bdba47d8d2d25cac",
    "round2k-squares.bin": "1fc7a16a6cd42cbc90cf8d61e783944e64aecb3c129467501476a5381786a6e6",
}
AUDIT = {
    "Round2kCertified": ["Round2kCertified.seven"],
    "Round2kOrderCheck": ["Round2kCertified.order14_report_mismatch"],
    "Round2kResult": ["MixedReport.first475_center", "MixedReport.first475_derivative",
                      "MixedReport.first475_secant", "MixedReport.center_after_eleven",
                      "MixedReport.derivative_after_eleven"],
}

if __name__ == "__main__":
    parent["base"]["main"](
        round_id="2k", parent_id="2j",
        pinned="743f305c9246fc30bd01d86bc547bcd11e2e2c74ba818ed1af2aacd97e7714c8",
        inherited=[WORK / "round2i-kernel", WORK / "round2h-kernel"],
        extra_data=parent["DATA"] | DATA, audit_decls=AUDIT,
    )
