from pathlib import Path
w=Path(__file__).resolve().parent
out=w.parent/"outputs"
pre="namespace HopfSpec.Round2hTrace\nset_option maxRecDepth 32768\nset_option maxHeartbeats 0\n"
def save(n,s):
    p=out/(n+".lean")
    if not p.exists() or p.read_text("utf8")!=s:p.write_text(s,encoding="utf8")
imports=[]
for group in range(4):
    name=f"Round2hTraceSums{group}"; imports.append(name)
    text="import Round2hTraceSum\n"+pre
    for s in range(group*8,group*8+8):
        for n,p,dim in [("center",22,4),("tangent",18,20)]:
            text+=f"theorem {n}Sum{s} : ∀ k : Fin {dim}, sumPass {n}Rows {n}Coeffs {p} {s} k.val=true := by decide +kernel\n"
    save(name,text+"end HopfSpec.Round2hTrace\n")
text="".join(f"import {n}\n" for n in imports)+pre
for n,p,dim in [("center",22,4),("tangent",18,20)]:
    text+=f"theorem {n}_sums (s : Fin 32) : ∀ k : Fin {dim}, sumPass {n}Rows {n}Coeffs {p} s.val k.val=true := by\n  fin_cases s\n"
    text+="".join(f"  · exact {n}Sum{s}\n" for s in range(32))
    text+=f"#print axioms {n}_sums\n"
save("Round2hTraceSumsChecked",text+"end HopfSpec.Round2hTrace\n")
