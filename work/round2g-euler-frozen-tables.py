"""Build a two-level table of independent small numerals for kernel reduction."""
from pathlib import Path
w=Path(__file__).resolve().parent
p=w.parent/"outputs/CoarseEulerFrozen.lean"
s=p.read_text("utf8")
left=s.index("def tableRows") if "def tableRows" in s else s.index("private def rowBlock0")
right=s.index("def tableGroups")
raw=(w/"round2g-euler-rows.bin").read_bytes()
rows=[int.from_bytes(raw[i:i+200],"little") for i in range(0,len(raw),200)]
code=""
def emit(L,depth=0):
    global code
    if len(L)==1:return L[0][1]
    mid=len(L)//2;n=L[mid][0];a=emit(L[:mid],depth+1);b=emit(L[mid:],depth+1)
    key=f"rowBranch{depth}_{n}"; code+=f"private def {key} (r : Nat) : Nat := if r < {n} then {a} r else {b} r\n"
    return key
for idx in range(36):
    vals=rows[33*idx:33*(idx+1)]
    code+=f"private def rowBlock{idx} : Array Nat := #["+",\n".join(hex(v) for v in vals)+"]\n"
    code+=f"private def rowLeaf{idx} (r : Nat) := rowBlock{idx}[r%33]!\n"
root=emit([(33*i,f"rowLeaf{i}") for i in range(36)])
code+=f"private def rowLookup := {root}\n"
s=s[:left]+code+s[right:]
s=s.replace("tableRows[r.val/33]! >>> (64*25*(r.val%33))","rowLookup r.val")
if p.read_text("utf8") != s:p.write_text(s,encoding="utf8")
