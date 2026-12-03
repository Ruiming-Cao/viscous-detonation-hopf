"""Emit one physical certificate per arc for the current mixed-order batch."""
from pathlib import Path
import re

O = Path(__file__).resolve().parent.parent / "outputs"
G = "center_of_checks derivative_of_checks".split()
L = "cStart vStart idStart cLink vLink dLink cReport dReport".split()
B = "cInlet cTube cEnd inlet_state inlet_columns strict end_state end_columns".split()

def read(n):
    return (O / (n + ".lean")).read_text(encoding="utf-8-sig")

def emit(n, s):
    (O / (n + ".lean")).write_text(s.strip()+"\n", encoding="utf8")

def geometry():
    fields=[]
    for mod, names in [("Round2kArcLinks",L),("Round2kArcBounds",B)]:
        for key in names:
            signature=re.search(r"theorem "+key+r" \(i : Fin 7\)(.*?)\s*:=",read(mod),re.S)[1]
            fields.append("  "+key+signature.replace("index7","index12").replace("\n    ","\n      "))
    text=read("Round2kCompose").replace("import Round2kArcLinks\nimport Round2kArcBounds","import Round2lArcData").replace("Round2kCertified","Round2lCertified").replace("Round2kArc","Round2lArc").replace("Fin 7","Fin 12").replace("index7","index12")
    text=text.replace("open Round2jChain Round2lArc Round2hTaylor PhysicalMatching",
                      "open Round2jChain Round2lArc Round2hTaylor PhysicalMatching TransitionNodes\n\nstructure Geometry (i : Fin 12) : Prop where\n"+"\n".join(fields))
    text=text.replace("_of_checks (i : Fin 12)","_of_checks (i : Fin 12) (g : Geometry i)")
    header,body=text.split("theorem center_of_checks",1)
    for key in L+B:
        body=re.sub(r"\b"+key+r" i\b", "g."+key, body)
    body=body.replace("[cInlet,", "[g.cInlet,").replace("[inlet_state,inlet_columns,","[g.inlet_state,g.inlet_columns,")
    emit("Round2lCompose",header+"theorem center_of_checks"+body)

def arc(i):
    rows=["Round2lFirstChecks"] if i==0 else [f"Round2lRow{i}S{s}B{b}" for s in range(8) for b in range(2)]
    areas=["Round2lFirstBounds","Round2lFirstLinks"] if i==0 else [f"Round2lSeg{i}Bounds",f"Round2lSeg{i}Links"]
    imports=["Round2lCompose",*areas,*rows]
    text="\n".join("import "+m for m in imports)+"\n\nnamespace HopfSpec.Round2lCertified\nopen Round2lArc MixedReport\n"
    pre="First." if i==0 else f"Seg{i}."
    text+=f"\nprivate theorem area : Geometry {i} :=\n  ⟨"+",\n   ".join(pre+k for k in L+B)+"⟩\n"
    text+=f"\ntheorem arc{i} : centerAt (index12 {i}) ∧ derivativeAt (index12 {i}) := by\n  constructor\n"
    for key,group in [("center","center"),("derivative","variation")]:
        if i==0:
            text+=f"  · exact {key}_of_checks 0 area first_{group}_point first_{group}_tube\n"
        else:
            text+=f"  · apply {key}_of_checks {i} area\n"
            for b in range(2):
                text+="    · intro s; fin_cases s\n"+"".join(f"      · exact {group}{i}_{s}_{b}\n" for s in range(8))
    emit(f"Round2lCertifiedArc{i}",text+f"\n#print axioms arc{i}\nend HopfSpec.Round2lCertified")

def complete():
    header="\n".join(f"import Round2lCertifiedArc{i}" for i in range(12))
    s=header+"\n\nnamespace HopfSpec.Round2lCertified\nopen Round2lArc MixedReport\n\n"
    s+="theorem twelve (i : Fin 12) : centerAt (index12 i) ∧ derivativeAt (index12 i) := by\n  fin_cases i\n"
    s+="".join(f"  · exact arc{i}\n" for i in range(12))
    emit("Round2lCertified",s+"\n#print axioms twelve\nend HopfSpec.Round2lCertified")

geometry()
for i in range(12):
    arc(i)
complete()

