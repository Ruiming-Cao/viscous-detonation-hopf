"""Exact fixed-point replay of the projected weighted center residual.

Each binary64 in the frozen arrays denotes its represented dyadic number.
No matrix solve or floating matrix multiply occurs here. Both row tests use
integer arithmetic, including maxima, division tests and output rounding.
"""
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import json
import re
import struct
import numpy as np

WORK = Path(__file__).resolve().parent
OUTPUT = WORK.parent / "outputs"
NODES, BLOCK, ARCS = 677, 4, 352
DIM, FIRST, STOP = NODES * BLOCK, 2, 2 + BLOCK * ARCS
PINS = {
    "A": "c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad",
    "radii": "2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf",
    "trial": "945d9f25e0b9d55e3d252beafc35f9a222d583bc1bcbf8e9af6fe82add5cfe6b",
    "J_data": "cee29b1d01e8be7381e01f09620cd82ecb9a90b5e66a1add0115bb15d260502c",
    "J_indices": "62393de584243502380cf0b4affb99fcbb10586d8a88d8ed1ceb26c68592ed72",
    "J_indptr": "32b8ef251299123b1872b0a2dc1b74605d5f028cf755ab420162b539bcdeccd8",
}


def digest(path):
    with path.open("rb") as f:
        h = sha256()
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
        return h.hexdigest()


def dyadic_int(value, shift):
    n, d = float(value).as_integer_ratio()
    k = shift + 1 - d.bit_length()
    assert k >= 0
    return n << k


def outward(value, places=18):
    scaled = -((-value.numerator * 10**places) // value.denominator)
    return f"{scaled // 10**places}.{scaled % 10**places:0{places}d}"


def check_weight_rule(radii, trial):
    q=lambda x: Fraction.from_float(float(x))
    left,ceiling,scale=q(radii[0]),q(1.e-10),q(1.e-6)
    for value,coords in zip(radii[1:-1],trial[1:-1]):
        target=max(left,min(ceiling,scale*max(abs(q(c)) for c in coords)))
        r=q(value)
        bits=int.from_bytes(struct.pack("<d",value),"little")
        near=[q(struct.unpack("<d",word.to_bytes(8,"little"))[0]) for word in (bits-1,bits+1)]
        twice=2*target
        assert near[0]+r <= twice <= r+near[1]
        if twice in (near[0]+r,r+near[1]):
            assert (bits % 2)==0


def exact_inputs(trial):
    node_file = OUTPUT / "LeftArcNodes.lean"
    matrix_file = OUTPUT / "LeftArcDyadicJump.lean"
    src = node_file.read_text(encoding="utf-8-sig")
    d = int(re.search(r"den : ℤ := (\d+)", src)[1])
    centers = [list(map(int, row.split(",")))
               for row in re.findall(r"\(!\[[^\]]+\],!\[([^\]]+)\]\)", src)]
    assert len(centers) == ARCS + 1 and len(centers[0]) == BLOCK
    mat_source = matrix_file.read_text(encoding="utf-8-sig")
    m = int(10**int(re.search(r"\(dyadicNumerator k j : ℝ\)/10\^(\d+)",mat_source)[1]))
    coef = re.search(r"def dyadicNumerator[^=]+:=\s*!!\[([^\]]+)\]", mat_source)[1]
    M = [list(map(int,row.split(","))) for row in coef.split(";")]
    assert len(M) == BLOCK and all(len(row) == BLOCK for row in M)
    for c,t in zip(centers, trial):
        for numerator,value in zip(c,t):
            a,b = float(value).as_integer_ratio()
            assert a * d == numerator * b
    D = m*d*d
    raw, linear, nonlinear = [], [], []
    for c, nex in zip(centers, centers[1:]):
        mag = max(map(abs,c))
        for k,row in enumerate(M):
            raw.append(d*abs(sum(x*y for x,y in zip(row,c))-m*nex[k]))
            linear.append(564*d*mag)
            nonlinear.append(49600*m*mag**2)
    totals = [a+b+c for a,b,c in zip(raw,linear,nonlinear)]
    return D,(raw,linear,nonlinear,totals),[digest(node_file),digest(matrix_file)]


def row_summary(values, denominator, radii, radius_shift):
    best = Fraction(0)
    index = -1
    for i,n in enumerate(values):
        candidate = Fraction(n << radius_shift, denominator*radii[i//BLOCK])
        if candidate > best:
            index,best = i,candidate
    return best,dict(row=index,node=index//4,xi_quarter_units=-672+index//4,
                     component=index%4,exact=str(best),upper18=outward(best))


def run():
    fixed = WORK / "round2d-frozen.npz"
    with np.load(fixed,allow_pickle=False) as f:
        A, R, trial = f["A"], f["radii"], f["trial"]
        jdata,jrow,jptr=f["J_data"],f["J_indices"],f["J_indptr"]
    for name,arr in zip(PINS,(A,R,trial,jdata,jrow,jptr)):
        assert sha256(arr.tobytes(order="C")).hexdigest()==PINS[name],name
    for name in ("A","radii"):
        assert digest(WORK/f"round2d-{name}.f64le")==PINS[name]
    assert A.shape==(DIM,DIM) and R.shape==(NODES,) and trial.shape==(NODES,4)
    assert all(a.dtype.str=="<f8" and np.isfinite(a).all() for a in (A,R,trial,jdata))
    assert min(R)>0 and len(jptr)==DIM+1 and jptr[0]==0 and jptr[-1]==len(jdata)==len(jrow)
    assert np.all(jptr[1:]>=jptr[:-1]) and min(jrow)>=0 and max(jrow)<DIM
    check_weight_rule(R,trial)
    D,input_terms,lean_hash=exact_inputs(trial)
    cap_nums=list(map(int,(WORK/"round2d-caps.txt").read_text(encoding="ascii").split()))
    assert cap_nums==[-((-(v<<210))//D) for v in input_terms[3]]
    rs=max(float(x).as_integer_ratio()[1].bit_length()-1 for x in R)
    radii=[dyadic_int(value,rs) for value in R]
    rw=[v for v in radii for _ in range(BLOCK)]
    js=max(float(x).as_integer_ratio()[1].bit_length()-1 for x in jdata)
    ji=[dyadic_int(x,js) for x in jdata]
    cols=[[(int(jrow[k]),ji[k]) for k in range(jptr[j],jptr[j+1])] for j in range(DIM)]
    a_scale=1074
    yden=D<<a_scale
    ijden=1<<(a_scale+js)
    weightsums=[[],[],[],[]]
    cap_sums=[]
    defect,unweighted=[],[]
    for i,row in enumerate(A):
        nums=[dyadic_int(x,a_scale) for x in row]
        restricted=[abs(v) for v in nums[FIRST:STOP]]
        for sums,inputs in zip(weightsums[:3],input_terms[:3]):
            sums.append(sum(x*y for x,y in zip(restricted,inputs)))
        weightsums[3].append(sum(sums[-1] for sums in weightsums[:3]))
        assert 1000*(weightsums[3][-1]<<rs) <= 223*yden*radii[i//BLOCK],f"failed row {i}"
        cap_sums.append(sum(v*c for v,c in zip(restricted,cap_nums)))
        assert 100000*(cap_sums[-1]<<rs) <= 22207*(1<<(a_scale+210))*radii[i//BLOCK]
        row_diff=[abs((ijden if i==j else 0)-sum(nums[k]*v for k,v in col))
                  for j,col in enumerate(cols)]
        defect.append(sum(v*w for v,w in zip(row_diff,rw)))
        unweighted.append(sum(row_diff))
    summaries=[row_summary(col,yden,radii,rs)[1] for col in weightsums]
    rounded_summary=row_summary(cap_sums,1<<(a_scale+210),radii,rs)[1]
    # In D^{-1}(I-AJ)D the radii's common binary denominator cancels.
    dmax,df=row_summary(defect,ijden,radii,0)
    umax=max(unweighted)
    return dict(scope="only input columns [2,1410), all 2708 output rows; rationalized trial Jacobian for separate inverse check",
                files=dict(frozen_sha256=digest(fixed),node_sha256=lean_hash[0],matrix_sha256=lean_hash[1],
                           raw_array_sha256=PINS),
                integer_arithmetic=dict(A_binary_denominator_exp=a_scale,J_binary_denominator_exp=js,
                  radii_binary_denominator_exp=rs,positive_radii=len(radii),tested_rows=len(weightsums[3])),
                limits=dict(left_radius=str(Fraction(radii[0],1<<rs)),right_radius=str(Fraction(radii[-1],1<<rs))),
                residual=dict(center=summaries[0],propagator=summaries[1],nonlinear=summaries[2],total=summaries[3],
                              certified_dyadic_ceilings=rounded_summary),
                inverse_defect=dict(weighted=df,unweighted_upper18=outward(Fraction(umax,ijden)),
                    unweighted_row=unweighted.index(umax),weighted_below_one=dmax<1))


if __name__=="__main__":
    result=run()
    Path(__file__).with_suffix(".json").write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print("352-arc weighted center bound",result["residual"]["total"]["upper18"])
    print("frozen weighted inverse defect",result["inverse_defect"]["weighted"]["upper18"])
