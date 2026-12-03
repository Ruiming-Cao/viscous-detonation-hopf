"""Freeze exact upper caps for the two direct-to-zero row tests."""
import argparse
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
from struct import iter_unpack, pack

WORK = Path(__file__).resolve().parent
START, STOP, ROWS, SCALE = 416, 672, 2708, 1 << 210


def ceil(x):
    return -((-x.numerator)//x.denominator)


def read_run(path, cols):
    meta = json.loads(path.with_suffix(".json").read_text(encoding="utf-8"))
    domain = path.with_suffix(".domain.txt").read_text(encoding="ascii").splitlines()
    data = path.read_text(encoding="ascii").splitlines()
    if len(data)!=STOP-START or len(domain)!=len(data) or meta["scope"]!=[START,STOP-1]:
        raise ValueError(f"incomplete arc range in {path}")
    parsed = []
    for i,(line,guard) in enumerate(zip(data,domain),START):
        row = line.split()
        node,vol,gap = guard.split()
        if int(row[0])!=i or int(node)!=i or min(Fraction(vol),Fraction(gap))<=0 or len(row)!=5+2*cols:
            raise ValueError(f"invalid row or domain at {i}")
        entries = []
        for j in range(cols):
            lo,hi = map(Fraction,row[1+2*j:3+2*j])
            if lo>hi:
                raise ValueError(f"inverted interval {i}/{j}")
            entries.append(max(abs(lo),abs(hi)))
        parsed.append(entries)
    return parsed,meta


def word_ticks(word):
    mantissa = word % (1<<52)
    exp = (word >> 52)%2048
    if exp==2047:
        raise ValueError("nonfinite frozen matrix")
    return mantissa if not exp else ((1<<52)+mantissa) << (exp-1)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("variation",type=Path,help="256-line outward variation report")
    parser.add_argument("--center",type=Path,default=WORK/"round2g-validated-center-416-672-32x22.txt")
    args=parser.parse_args()
    centers,cm=read_run(args.center,4)
    derivatives,dm=read_run(args.variation,16)
    if cm["source_sha256"] != dm["source_sha256"] or cm["data_sha256"]!=dm["data_sha256"]:
        raise ValueError("interval runs used different sources or data")
    inputs=[WORK/"round2d-A.f64le",WORK/"round2d-radii.f64le"]
    for path in inputs:
        if sha256(path.read_bytes()).hexdigest()!=cm["data_sha256"][path.name]:
            raise ValueError(f"input changed: {path}")
    weights=[Fraction(x) for x, in iter_unpack("<d",inputs[1].read_bytes())]
    if len(weights)!=677 or min(weights)<=0:
        raise ValueError("invalid weights")
    ca=[ceil(z*SCALE) for row in centers for z in row]
    da=[ceil(sum(row[4*k:4*k+4])*weights[i]*SCALE)
        for i,row in enumerate(derivatives,START) for k in range(4)]
    worst=[(Fraction(-1),0),(Fraction(-1),0)]
    with inputs[0].open("rb") as f:
        for q in range(ROWS):
            entire=f.read(8*ROWS)
            if len(entire)!=8*ROWS:
                raise ValueError("incomplete matrix row")
            words=entire[(2+4*START)*8:(2+4*STOP)*8]
            av=[word_ticks(v) for v, in iter_unpack("<Q",words)]
            for k,caps in enumerate((ca,da)):
                ratio=Fraction(sum(a*b for a,b in zip(av,caps)),(1<<1074)*SCALE)/weights[q//4]
                if ratio>worst[k][0]:
                    worst[k]=(ratio,q)
        if f.read(1):
            raise ValueError("unexpected trailing matrix data")
    caps_path=WORK/"round2g-direct-caps.bin"
    limits_path=WORK/"round2g-direct-limits.bin"
    caps_path.write_bytes(b"".join(z.to_bytes(32,"little") for z in ca+da))
    limits=[ceil(v*10000) for v,_ in worst]
    limits_path.write_bytes(pack("<QQ",*limits))
    paths=[args.center,args.variation,caps_path,limits_path,WORK/"round2g-validated-flow.cpp"]
    manifest=dict(range=[START,STOP],scale="2^210",ordering="1024 centers then 1024 variations",rows=ROWS,
        maximum_rows=[q for _,q in worst],maximum_exact=[str(v) for v,_ in worst],
        upper_per_ten_thousand=limits,
        sha256={p.name:sha256(p.read_bytes()).hexdigest() for p in paths})
    if manifest["sha256"]["round2g-validated-flow.cpp"]!=cm["source_sha256"]:
        raise ValueError("source of interval files changed")
    (WORK/"round2g-direct-caps.json").write_text(json.dumps(manifest,indent=2)+"\n",encoding="utf-8")
    print("Ten-thousandth limits",limits,"worst rows",manifest["maximum_rows"])


if __name__=="__main__":
    main()
