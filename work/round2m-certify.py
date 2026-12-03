"""Emit one physical certificate per arc for the current mixed-order batch."""
from pathlib import Path

O = Path(__file__).resolve().parent.parent / "outputs"
L = "cStart vStart idStart cLink vLink dLink cReport dReport".split()
B = "cInlet cTube cEnd inlet_state inlet_columns strict end_state end_columns".split()

def read(n):
    return (O / (n + ".lean")).read_text(encoding="utf-8-sig")

def emit(n, s):
    (O / (n + ".lean")).write_text(s.strip()+"\n", encoding="utf8")

def arc(i):
    rows=["Round2mFirstChecks"] if i==0 else [f"Round2mRow{i}S{s}B{b}" for s in range(8) for b in range(2)]
    areas=["Round2mFirstBounds","Round2mFirstLinks"] if i==0 else [f"Round2mSeg{i}Bounds",f"Round2mSeg{i}Links"]
    imports=["Round2mCompose",*areas,*rows]
    text="\n".join("import "+m for m in imports)+"\n\nnamespace HopfSpec.Round2mCertified\nopen Round2mArc MixedReport\n"
    pre="First." if i==0 else f"Seg{i}."
    text+=f"\nprivate theorem area : Geometry {i} :=\n  ⟨"+",\n   ".join(pre+k for k in L+B)+"⟩\n"
    text+=f"\ntheorem arc{i} : centerAt (index18 {i}) ∧ derivativeAt (index18 {i}) := by\n  constructor\n"
    for key,group in [("center","center"),("derivative","variation")]:
        if i==0:
            text+=f"  · exact {key}_of_checks 0 area first_{group}_point first_{group}_tube\n"
        else:
            text+=f"  · apply {key}_of_checks {i} area\n"
            for b in range(2):
                text+="    · intro s; fin_cases s\n"+"".join(f"      · exact {group}{i}_{s}_{b}\n" for s in range(8))
    emit(f"Round2mCertifiedArc{i}",text+f"\n#print axioms arc{i}\nend HopfSpec.Round2mCertified")

def complete():
    header="\n".join(f"import Round2mCertifiedArc{i}" for i in range(18))
    s=header+"\n\nnamespace HopfSpec.Round2mCertified\nopen Round2mArc MixedReport\n\n"
    s+="theorem eighteen (i : Fin 18) : centerAt (index18 i) ∧ derivativeAt (index18 i) := by\n  fin_cases i\n"
    s+="".join(f"  · exact arc{i}\n" for i in range(18))
    emit("Round2mCertified",s+"\n#print axioms eighteen\nend HopfSpec.Round2mCertified")

src = read("Round2lCompose").replace("Round2l", "Round2m")
src = src.replace("Fin 12", "Fin 18").replace("index12", "index18")
src = src.replace("by by_cases he : i=0 <;> simp [cOrder,he]", "by fin_cases i <;> decide")
emit("Round2mCompose", src)
for i in range(18):
    arc(i)
complete()

