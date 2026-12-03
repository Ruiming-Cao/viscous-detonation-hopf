"""Instantiate the 2j finite interval checks for an eight-substep batch of seven arcs."""
from pathlib import Path
out=Path(__file__).resolve().parent.parent/"outputs"
def source(suffix):
    return (out/f"Round2jArc{suffix}.lean").read_text(encoding="utf8").replace("Round2jArc","Round2kArc").replace("(i : Fin 4)","(i : Fin 7)")
def save(suffix,text):
    dest=out/f"Round2kArc{suffix}.lean"
    if not dest.exists() or dest.read_text("utf8")!=text:dest.write_text(text,encoding="utf8")
data=source("Data").replace("round2j-","round2k-").replace(' 32 2160',' 56 2448').replace(' 32 9360',' 56 9360').replace(' 32 288',' 56 288').replace(' 32 1440',' 56 1440').replace('384*30','384*34')
data=data.replace("import Round2hStrict671","import Round2hStrict671\nimport Round2jCoverage").replace("def cWords", """def index7 (i : Fin 7) : Fin 256 := MixedReport.batchIndex 4 (by decide) i
def cOrder (i : Fin 7) : Nat := if i=0 then 16 else 14
def cWords""")
save("Data",data)
save("Links",source("Links").replace("index4","index7"))
save("BoundCore",source("BoundCore").replace("(cState i s 3) 13","(cState i s 3) (cOrder i-1)"))
for i in range(7):
    for group in range(2):
        s=source(f"Bound0{group}")
        for j in range(4*group,4*group+4):
            s=s.replace(f"bound0_{j} : Bound 0 {j}",f"bound{i}_{j} : Bound {i} {j}")
        save(f"Bound{i}{group}",s)
results=source("Bounds").replace("(cState i s 3) 13","(cState i s 3) (cOrder i-1)")
for i in range(4,7):
    results=results.replace("namespace HopfSpec.Round2kArc",f"import Round2kArcBound{i}0\nimport Round2kArcBound{i}1\nnamespace HopfSpec.Round2kArc",1)
extra="".join(f"  · exact bound{i}_{j}\n" for i in range(4,7) for j in range(8))
save("Bounds",results.replace("theorem cInlet",extra+"theorem cInlet",1))
