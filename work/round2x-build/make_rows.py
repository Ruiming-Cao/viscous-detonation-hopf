"""One Lean process per archived row with disjoint local reduction chunks."""
from pathlib import Path
import argparse
import struct

HERE = Path(__file__).resolve().parent
WORK = HERE.parent
COUNT = 2708
UNIT = 1 << 1074


def generate(q, width):
    if not 0 <= q < COUNT or not 1 <= width <= COUNT:
        raise ValueError((q, width))
    with (WORK / "round2d-A.f64le").open("rb") as f:
        f.seek(8*q*COUNT)
        row = f.read(8*COUNT)
    weight, = struct.unpack_from("<d", (WORK/"round2d-radii.f64le").read_bytes(), 8*(q//4))
    num, den = weight.as_integer_ratio()
    d = num*(UNIT//den)*UNIT**2
    tag = f"r{q:04d}"
    # Bounds in units 1e-16 from an independent exact pass, used only as proof search hints.
    import runpy
    old = runpy.run_path(str(WORK/"round2u-generate.py"))
    a, blocks, weights, left = old["decode"](row), old["blocks"], old["weights"], old["left"]
    cost = []
    for j in range(COUNT):
        n, c = divmod(j, 4)
        v = sum(a[2+4*n+k]*blocks[16*n+4*k+c] for k in range(4)) if n < 676 else 0
        if n:
            v -= a[2+4*(n-1)+c]*UNIT
        if n == 672 and c == 0:
            v += a[2706]*UNIT
        if n == 676 and c >= 2:
            v += a[2707]*UNIT
        if n == 0:
            v += a[0]*left[0][c]+a[1]*left[1][c]
        cost.append(abs((d if q==j else 0)-v*weights[n]))
    raw_name = tag+".bin"
    (HERE/raw_name).write_bytes(row)
    lines = ["import Round2uRowBatch", "namespace HopfSpec.MixedReport.FrozenRows.FastRows",
             "open LeftArc.WeightedBatch FrozenMatching RowBatch", "set_option maxHeartbeats 0",
             "set_option maxRecDepth 20000", f"namespace R{q:04d}",
             f'private def packed : ℕ := (packed_f64_rows "{raw_name}" 1 2708)[0]!',
             f"private def den : ℤ := 0x{d:x}",
             f"private theorem raw_ok : packed=packedA[{q}]! := by decide +kernel",
             f"private theorem den_ok : den=IntCheck.denominator {q} := by decide +kernel"]
    parts = []
    for s in range(0, COUNT, width):
        n = min(width,COUNT-s)
        cap = (sum(cost[s:s+n])*10**16+d-1)//d
        label = f"leaf{s}"
        lines.append(f"private theorem {label} : Budget packed {q} den {s} {n} {cap} := by decide +kernel")
        parts.append((s,n,cap,label))
    while len(parts)>1:
        out = []
        for ix in range(0,len(parts)-1,2):
            s,n,a,x = parts[ix]
            t,m,b,y = parts[ix+1]
            assert t == s+n
            label = f"join{s}n{n+m}"
            lines.append(f"private theorem {label} : Budget packed {q} den {s} {n+m} {a+b} := @join packed {q} den {s} {n} {m} {a} {b} {x} {y}")
            out.append((s,n+m,a+b,label))
        if len(parts)%2:
            out.append(parts[-1])
        parts=out
    _,_,total,last=parts[0]
    assert total<=800000
    lines += [f"end R{q:04d}",f"open R{q:04d}",
        f"theorem {tag} : (∑ j : Row, |coeff {q} j|) ≤ 8/10^11 :=",
        f"  close_row {q} (p:=packed) (d:=den) (b:={total}) raw_ok den_ok (by decide) {last}",
        f"#print axioms {tag}", "end HopfSpec.MixedReport.FrozenRows.FastRows"]
    (HERE / f"Round2xFast{q:04d}.lean").write_text("\n".join(lines)+"\n",encoding="utf8")


if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("row",nargs="+",type=int)
    parser.add_argument("--width",type=int,default=64)
    args=parser.parse_args()
    for q in args.row:
        generate(q,args.width)
