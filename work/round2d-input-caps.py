"""Recreate the dyadic ceilings from the two archived integer tables."""

from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
nodes = (root / "outputs/LeftArcNodes.lean").read_text(encoding="utf8")
coeffs = (root / "outputs/LeftArcDyadicJump.lean").read_text(encoding="utf8")
den = int(re.search(r"private def den : ℤ := (\d+)", nodes)[1])
points = [
    list(map(int, row.split(",")))
    for row in re.findall(r"\(!\[[^\]]+\],!\[([^\]]+)\]\)", nodes)
]
rows = re.search(r"!!\[([^\]]+)\]", coeffs)[1].split(";")
matrix = [list(map(int, row.split(","))) for row in rows]
assert len(points) == 353 and all(len(row) == 4 for row in points)
assert len(matrix) == 4 and all(len(row) == 4 for row in matrix)

entries = []
for i in range(352):
    x, y = points[i : i + 2]
    size = max(map(abs, x))
    nums = []
    for k in range(4):
        jump = sum(m * a for m, a in zip(matrix[k], x)) - 10**15 * y[k]
        num = ((abs(jump) + 564 * size) * den + 49600 * 10**15 * size**2) * 2**210
        denom = 10**15 * den**2
        nums.append((num + denom - 1) // denom)
    entries.append(nums)

(root / "work/round2d-caps.txt").write_text(
    "".join(" ".join(map(str, row)) + "\n" for row in entries), encoding="ascii"
)
path = root / "outputs/MatchingInputCaps.lean"
source = path.read_text(encoding="utf8")
first, tail = source.split("-- BEGIN generated ceilings")
old, last = tail.split("-- END generated ceilings")
tables = []
for b in range(22):
    body = ",\n".join("  ![" + ",".join(map(str, row)) + "]" for row in entries[16*b:16*b+16])
    tables.append(f"private def capBlock{b} : Array (Fin 4 → ℕ) := #[\n{body}]")
blocks = ",".join(f"capBlock{b}" for b in range(22))
tables.append(f"private def capBlocks : Array (Array (Fin 4 → ℕ)) := #[{blocks}]")
path.write_text(first+"-- BEGIN generated ceilings\n"+"\n\n".join(tables)+"\n-- END generated ceilings"+last,encoding="utf8")
