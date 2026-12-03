"""Generate per-row, kernel-checked caps from the same frozen binary input."""
from pathlib import Path
from struct import iter_unpack
from fractions import Fraction
import json
import sys

w = Path(__file__).resolve().parent
rows = w/"round2u-rows"
rows.mkdir(exist_ok=True)
N = 2708
D = 1<<1074

def ticks(x):
    a,b = x.as_integer_ratio()
    return a*(D//b)

def decode(buf):
    return [ticks(x) for x, in iter_unpack("<d",buf)]

weights = decode((w/"round2d-radii.f64le").read_bytes())
blocks = decode((w/"round2e-trial-blocks.f64le").read_bytes()+(w/"round2f-blocks.f64le").read_bytes())
left = [[6926553530299049*(D>>55),899261891084245*(D>>50),424470386609523*(D>>50),3852902181894855*(D>>53)],
        [0,0,-2790087226657107*(D>>53),8564172562615231*(D>>53)]]

def save(path,body):
    if not path.exists() or path.read_bytes()!=body:
        path.write_bytes(body)

def make_row(q):
    if not 0<=q<N: raise ValueError(q)
    with (w/"round2d-A.f64le").open("rb") as f:
        f.seek(8*q*N)
        raw = f.read(8*N)
    a = decode(raw)
    den = weights[q//4]*D**2
    cost = []
    for j in range(N):
        n,c = divmod(j,4)
        v = sum(a[2+4*n+k]*blocks[16*n+4*k+c] for k in range(4)) if n<676 else 0
        if n>0: v -= a[2+4*(n-1)+c]*D
        if n==672 and c==0: v += a[2706]*D
        if n==676 and c>=2: v += a[2707]*D
        if n==0: v += a[0]*left[0][c]+a[1]*left[1][c]
        cost.append(abs((den if q==j else 0)-v*weights[n]))
    assert sum(cost)*10**11 <= 8*den
    row = f"r{q:04}"
    name = f"Round2uBatch{q:04}"
    save(rows/(row+".bin"), raw)
    p,d = row+"Packed",row+"Den"
    lines = ["import Round2uRowBatch","namespace HopfSpec.MixedReport.FrozenRows.RowBatch",
        "open LeftArc.WeightedBatch FrozenMatching","set_option maxHeartbeats 0","set_option maxRecDepth 5000",
        f'private def {p} : ℕ := (packed_f64_rows "{row}.bin" 1 2708)[0]!',
        f"private def {d} : ℤ := 0x{den:x}",
        f"private theorem {row}Bits : {p} = packedA[{q}]! := by decide +kernel",
        f"private theorem {row}Scale : {d} = IntCheck.denominator {q} := by decide +kernel"]
    namespace="HopfSpec.MixedReport.FrozenRows.RowBatch"
    def combine(nodes, dest):
        while len(nodes)>1:
            pending=[]
            for i in range(0,len(nodes)-1,2):
                s,n,a,x=nodes[i]
                t,m,b,y=nodes[i+1]
                assert s+n==t
                label=f"{row}S{s}N{n+m}"
                dest.append(f"private theorem {label} : Budget {p} {q} {d} {s} {n+m} {a+b} := @join {p} {q} {d} {s} {n} {m} {a} {b} {x} {y}")
                pending.append((s,n+m,a+b,label))
            if len(nodes)%2: pending.append(nodes[-1])
            nodes=pending
        return nodes[0]
    leaves=[]
    for s in range(0,N,16):
        n=min(N-s,16)
        cap=(10**16*sum(cost[s:s+n])+den-1)//den
        label=f"{row}G{s//16}"
        leaves.append((s,n,cap,label))
    def prove_leaves(nodes,dest):
        for s,n,cap,label in nodes:
            dest.append(f"private theorem {label} : Budget {p} {q} {d} {s} {n} {cap} := by decide +kernel")
        return combine(nodes,dest)
    head=[f"namespace {namespace}","open LeftArc.WeightedBatch FrozenMatching",
          "set_option maxHeartbeats 0","set_option maxRecDepth 5000"]
    data=name+"Data"
    save(rows/(data+".lean"),("\n".join(x.removeprefix("private ") for x in lines)+f"\nend {namespace}\n").encode("utf8"))
    tops=[]
    parts=[]
    for start in range(0,len(leaves),48):
        part=start//48
        module=name+f"P{part}"
        sections=[f"import {data}",*head]
        s,n,c,label=prove_leaves(leaves[start:start+48],sections)
        top=f"{row}Part{part}"
        sections+= [f"theorem {top} : Budget {p} {q} {d} {s} {n} {c} := {label}",f"end {namespace}"]
        save(rows/(module+".lean"),("\n".join(sections)+"\n").encode("utf8"))
        tops.append((s,n,c,top))
        parts.append(module)
    lines=[*(f"import {part}" for part in parts),*head]
    _,_,cap,last=combine(tops,lines)
    if cap>800000: raise ValueError((q,cap))
    lines += [f"theorem {row} : (∑ j : Row, |coeff {q} j|) ≤ 8/10^11 :=",
        f"  close_row {q} (p:={p}) (d:={d}) (b:={cap}) {row}Bits {row}Scale (by decide) {last}",
        f"#print axioms {row}",f"end {namespace}"]
    save(rows/(name+".lean"),("\n".join(lines)+"\n").encode("utf8"))
    return name

if __name__=="__main__":
    for token in sys.argv[1:]:
        print(make_row(int(token)))
