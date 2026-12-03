"""Instantiate the 2k Lean checker with separately importable seven-/eight-step link evidence."""
from pathlib import Path
import re,sys
out=Path(__file__).resolve().parent.parent/"outputs"
round_id=sys.argv[1] if len(sys.argv)>1 else "2l"
count,offset,high={"2l":(12,11,[0]),"2m":(18,23,[0,11,15]),"2n":(2,41,[])}[round_id]
def source(suffix):
    return ((out/f"Round2kArc{suffix}.lean").read_text("utf8")
        .replace("Round2kArc","Round2lArc").replace("round2k-","round2l-")
        .replace("(i : Fin 7)","(i : Fin 12)").replace("index7","index12"))
def save(name,s):
    name=name.replace("Round2l","Round"+round_id)
    s=s.replace("Round2l","Round"+round_id).replace("round2l-","round"+round_id+"-")
    s=s.replace("Fin 12",f"Fin {count}").replace("index12",f"index{count}")
    s=s.replace(" 96 ",f" {8*count} ").replace("batchIndex 11 ",f"batchIndex {offset} ")
    if high:
        s=s.replace("if i=0 then 16", "if "+" ∨ ".join(f"i={k}" for k in high)+" then 16")
    else:
        s=s.replace("def cOrder (i : Fin 2) : Nat := if i=0 then 16 else 14","def cOrder (_i : Fin 2) : Nat := 14")
        s=s.replace(" 2448"," 2160").replace(" 9360"," 7920").replace("384*34","384*30").replace("384*26","384*22")
        s=s.replace(" 11=true"," 9=true")
    s=s.replace(f"(index{count} 0)=475",f"(index{count} 0)={464+offset}")
    s=s.replace(f"(index{count} 11)=487",f"(index{count} {count-1})={464+offset+count}")
    s=s.replace("∀ i : Fin 11, PhysicalMatching.dst",f"∀ i : Fin {count-1}, PhysicalMatching.dst")
    path=out/(name+".lean")
    if not path.exists() or path.read_text("utf8")!=s:path.write_text(s,encoding="utf8")
def imports(names):return "".join(f"import {n}\n" for n in names)
def local(i):return "First" if i==0 else f"Seg{i}"
def at_seg(text,i):
    return re.sub(r"\bi\b",f"({i}:Fin 12)",text.replace(" (i : Fin 12)",""))
def split_theorems(s):
    pre,decls=s.split("theorem ",1)
    body,_=decls.rsplit("end HopfSpec.",1)
    return pre,["theorem "+x for x in body.strip().split("\ntheorem ")]

save("Round2lArcData",source("Data").replace(" 56 "," 96 ").replace("batchIndex 4 ","batchIndex 11 "))
save("Round2lArcBoundCore",source("BoundCore"))
linkpre,links=split_theorems(source("Links"))
boundtext=source("Bounds")
pt=boundtext.index("theorem cInlet")
_,projections=split_theorems(boundtext[pt:])
projpre="namespace HopfSpec.Round2lArc\nopen Round2hTaylor\n"
for i in range(count):
    name=local(i)
    # Check raw boundary rows at their actual segment ordinal, so a single segment can be imported.
    scope=f"namespace HopfSpec.Round2lArc.{name}"
    linkbody="\n".join(at_seg(t,i).replace("fin_cases ("+str(i)+":Fin 12) <;> ","") for t in links)
    save(f"Round2l{name}Links",linkpre.replace("namespace HopfSpec.Round2lArc",scope)+linkbody+f"\nend HopfSpec.Round2lArc.{name}\n")
    for g in range(2):
        txt=source(f"Bound0{g}")
        for j in range(g*4,g*4+4):
            txt=txt.replace(f"bound0_{j} : Bound 0 {j}",f"bound{i}_{j} : Bound {i} {j}")
        save(f"Round2lArcBound{i}{g}",txt)
    body=(imports(f"Round2lArcBound{i}{g}" for g in range(2))+scope+"\nopen Round2hTaylor\n"+
          f"theorem all_bounds (s : Fin 8) : Bound {i} s := by\n  fin_cases s\n"+
          "".join(f"  · exact bound{i}_{s}\n" for s in range(8)))
    body+="\n".join(at_seg(t,i).replace(f"all_bounds ({i}:Fin 12) s","all_bounds s") for t in projections)
    save(f"Round2l{name}Bounds",body+f"\nend HopfSpec.Round2lArc.{name}\n")

# The whole-batch wrappers use only the already checked per-arc declarations.
for group,decls,pre in (("Links",links,linkpre),("Bounds",projections,projpre)):
    mod=imports(f"Round2l{local(i)}{group}" for i in range(count))
    mod+=pre[pre.index("namespace HopfSpec.Round2lArc"):]
    if group=="Links":mod+="set_option exponentiation.threshold 2048\n"
    for t in decls:
        head=t.split(":=",1)[0].rstrip(); name=head.split()[1]
        rest=re.findall(r"\(([^()]+?) : Fin [0-9]+\)",head.split(") :",1)[0]+")")
        args=" ".join(rest[1:])
        mod+=head+" := by\n  fin_cases i\n"+"".join(f"  · exact {local(i)}.{name} {args}\n" for i in range(count))
    if group=="Links":
        mod+="""theorem batch_node_links :
    PhysicalMatching.src (index12 0)=475 ∧ PhysicalMatching.dst (index12 11)=487 ∧
    ∀ i : Fin 11, PhysicalMatching.dst (index12 i.castSucc)=PhysicalMatching.src (index12 i.succ) := by
  decide +kernel
"""
    save(f"Round2lArc{group}",mod+"end HopfSpec.Round2lArc\n")
