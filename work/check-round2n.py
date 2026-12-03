"""Audit the arc 505–506 proofs against the certified 505-arc prefix."""
import ast
from fractions import Fraction
from pathlib import Path
import re
import runpy
import struct
import sys
from zipfile import ZipFile

WORK = Path(__file__).resolve().parent
base = runpy.run_path(str(WORK / "check-round2i.py"))
DATA = {
    "round2n-center-table.bin": "633fd18c4eb6c70131fb5a22b4f0f2eff734a838f9bb857493ced2a4f85658d1",
    "round2n-center-stages.bin": "870d8e628f64913747815d615b3aeec04ec1453ba04204cc2bbe0688ec750910",
    "round2n-variation-table.bin": "9c598c51b9c8885a580f8027a6e4e6c169c5cacf855beaa7004854fc0ca748be",
    "round2n-variation-stages.bin": "e844c1511a3608be1fcb4da2233a3cb8a9f7670b150cf8a238b2233ff54a7719",
    "round2n-squares.bin": "0dc0e2eaf4c037fcac3ca5f8462e465d7c295e6b61b04a87722f641e6dcb86ec",
    "round2d-frozen.npz": "7f02ae44d34d638fb5462e029ddd8d80715f181c404ae1885163b2e597f27808",
}
AUDIT = {
    "Round2nLeftLabels": ["MixedReport.first_node_left_labels"],
    "Round2nLeftCenter": ["LeftFrame.frozenLeft_center", "LeftFrame.graphRows_center_remainder"],
    "Round2nMinimum": ["LeftTailMinimum.nonneg"],
    "Round2nLeftPhysical": ["LeftFrame.frozenLeft_physical"],
    "Round2nSystem": ["MixedReport.system_zero_iff", "MixedReport.system_matching_of_bounds"],
    "Round2nFrozenLeft": ["LeftFrame.frozenLeft_separates", "LeftFrame.frozenLeft_tail_iff",
                          "LeftFrame.frozenLeft_decay"],
    "Round2nSeam": ["Round2nArc.seam_505"],
    "Round2nOrderCheck": ["Round2nArc.ninth_lower_misses"],
    "Round2nTaylor": ["TaylorArc.report"],
    "Round2nCertified": ["Round2nCertified.two"],
    "Round2nResult": ["MixedReport.first_43_reports", "MixedReport.first507_center",
                      "MixedReport.first507_derivative", "MixedReport.first507_secant",
                      "MixedReport.first507_weighted_secant", "MixedReport.first507_physical_matching_test",
                      "MixedReport.center_after_43", "MixedReport.derivative_after_43",
                      "MixedReport.secant_after_43"],
}

def check_left_rows():
    """Check that the two Lean rows agree exactly with the frozen sparse Jacobian."""
    def numbers(archive, name, dtype):
        blob = archive.read(name + ".npy")
        assert blob[:8] == b"\x93NUMPY\x01\x00"
        begin = 10 + int.from_bytes(blob[8:10], "little")
        header = ast.literal_eval(blob[10:begin].decode("ascii"))
        assert header["descr"] == dtype and not header["fortran_order"]
        fmt = {"<f8": "<d", "<i4": "<i"}[dtype]
        values = [x for (x,) in struct.iter_unpack(fmt, blob[begin:])]
        assert header["shape"] == (len(values),)
        return values

    with ZipFile(WORK / "round2d-frozen.npz") as archive:
        values = numbers(archive, "J_data", "<f8")
        rows = numbers(archive, "J_indices", "<i4")
        pointers = numbers(archive, "J_indptr", "<i4")
    assert len(pointers) == 2709 and pointers[0] == 0 and pointers[-1] == len(values) == len(rows)
    expected = [[Fraction(0) for _ in range(4)] for _ in range(2)]
    for j, (start, stop) in enumerate(zip(pointers, pointers[1:])):
        assert start <= stop
        for k in range(start, stop):
            if rows[k] < 2:
                assert 0 <= rows[k] and j < 4
                expected[rows[k]][j] += Fraction.from_float(values[k])
    source = (WORK.parent / "outputs/Round2nFrozenLeft.lean").read_text(encoding="utf8")
    literal = source.split("def frozenLeftCoeff", 1)[1].split("def frozenLeft", 1)[0]
    data = re.fullmatch(r"\s*!\[!\[([^\]]+)\],\s*!\[([^\]]+)\]\]\s*", literal.split(":=", 1)[1])
    assert data and [[Fraction(x.strip()) for x in row.split(",")] for row in data.groups()] == expected

if __name__ == "__main__":
    if "--modules" not in sys.argv:
        check_left_rows()
    inherited = ("2l", "2k", "2j", "2i", "2h")
    frozen = {}
    for r in ("2j", "2k", "2l", "2m"):
        frozen.update(runpy.run_path(str(WORK / f"check-round{r}.py"))["DATA"])
    base["main"](round_id="2n", parent_id="2m",
                 pinned="c03449cdc2aa335725462294ff1f0bc26b6b74afc8029f33984d7d60c2cf2c6e",
                 inherited=[WORK / f"round{r}-kernel" for r in inherited],
                 extra_data=frozen | DATA, audit_decls=AUDIT)
