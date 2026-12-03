"""Check every frozen coefficient as the derivative of the named matching rows."""
from array import array
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import ast
import json
import struct
import sys

HERE = Path(__file__).resolve().parent
WORK = HERE.parent
DIM = 2708
assert sys.byteorder == "little"


def npy(archive, name, fmt):
    with archive.open(name + ".npy") as src:
        assert src.read(8) == b"\x93NUMPY\x01\x00"
        header = ast.literal_eval(src.read(struct.unpack("<H", src.read(2))[0]).decode())
        assert header["descr"] == {"i":"<i4", "d":"<f8"}[fmt] and not header["fortran_order"]
        data = src.read()
    out = array(fmt)
    out.frombytes(data)
    assert len(out)==header["shape"][0]
    return out, sha256(data).hexdigest()


def doubles(name, pins, key):
    data = (WORK/name).read_bytes()
    assert sha256(data).hexdigest()==pins[key]
    out = array("d")
    out.frombytes(data)
    return out


def scale_row(values):
    parts = [x.as_integer_ratio() for x in values]
    exp = max(d.bit_length()-1 for _,d in parts)
    return [n << (exp+1-d.bit_length()) for n,d in parts], exp


def main():
    freeze = json.loads((WORK/"round2d-freeze.json").read_bytes())
    pins = freeze["sha256"]
    weights = doubles("round2d-radii.f64le",pins,"radii")
    weights, weight_exp = scale_row(weights)
    weights = [n for n in weights for _ in range(4)]
    assert len(weights)==DIM and min(weights)>0
    with ZipFile(WORK/"round2d-frozen.npz") as ar:
        indices, ih = npy(ar,"J_indices","i")
        ptr, ph = npy(ar,"J_indptr","i")
        val, vh = npy(ar,"J_data","d")
        assert [ih,ph,vh]==[pins["J_indices"],pins["J_indptr"],pins["J_data"]]
    raw1=(WORK/"round2e-trial-blocks.f64le").read_bytes()
    raw2=(WORK/"round2f-blocks.f64le").read_bytes()
    blocks=array("d"); blocks.frombytes(raw1+raw2)
    assert len(blocks)==676*16
    # Construct the system from its mathematical rows, independently of the CSC ordering.
    rows = [{} for _ in range(DIM)]
    left = [[(6926553530299049,2**55),(899261891084245,2**50),
             (424470386609523,2**50),(3852902181894855,2**53)],
            [(0,1),(0,1),(-2790087226657107,2**53),(8564172562615231,2**53)]]
    for i,coeff in enumerate(left):
        for k,(a,b) in enumerate(coeff):
            if a:
                x=a/b; assert x.as_integer_ratio()==Fraction(a,b).as_integer_ratio()
                rows[i][k]=x
    for i in range(676):
        for k in range(4):
            r=2+4*i+k
            for j in range(4):
                x=blocks[16*i+4*k+j]
                if x: rows[r][4*i+j]=x
            rows[r][4*(i+1)+k]=-1.
    rows[2706][4*672]=1.
    rows[2707][4*676+2]=rows[2707][4*676+3]=1.
    columns=[{} for _ in range(DIM)]
    for i,row in enumerate(rows):
        for j,x in row.items(): columns[j][i]=x
    for j,col in enumerate(columns):
        rec={};seen=set()
        for k in range(ptr[j],ptr[j+1]):
            i,x=indices[k],val[k]
            assert i not in seen
            seen.add(i)
            if x:rec[i]=x
        assert rec==col,(j,rec,col)
    jexp=max(x.as_integer_ratio()[1].bit_length()-1 for col in columns for x in col.values())
    icols=[[(i,n<<(jexp+1-d.bit_length())) for i,x in col.items()
            for n,d in [x.as_integer_ratio()]] for col in columns]
    best=Fraction(-1);results=[];errors={};reversed_weight=Fraction(0)
    raw=(WORK/"round2d-A.f64le").read_bytes()
    assert sha256(raw).hexdigest()==pins["A"] and len(raw)==8*DIM**2
    for q in range(DIM):
        row,exp=scale_row(struct.unpack_from(f"<{DIM}d",raw,8*DIM*q))
        one=1<<(jexp+exp)
        diff=[(one if q==j else 0)-sum(row[i]*x for i,x in col) for j,col in enumerate(icols)]
        sums=[abs(t)*w for t,w in zip(diff,weights)]
        total=Fraction(sum(sums),one*weights[q]); results.append(total)
        if total>best:
            best=total; best_row=q
            j=max(range(DIM),key=sums.__getitem__)
            maxcol=(j,str(Fraction(diff[j]*weights[j],one*weights[q])))
        if q==2706:
            # A manually selected stress case for successor sign, transpose, and row weighting.
            j=2703; c=icols[j]; sig=-1<<jexp
            left_succ=2+4*(j//4-1)+j%4
            only_successor=next(x for i,x in c if i==left_succ)
            assert only_successor==sig
            om=diff[j]+row[left_succ]*sig
            inv=Fraction(diff[j]*weights[q],one*weights[j])
            errors=dict(original_signed=float(Fraction(diff[j]*weights[j],one*weights[q])),
                        flipped_successor_signed=float(Fraction((om+row[left_succ]*sig)*weights[j],one*weights[q])),
                        omitted_predecessor_signed=float(Fraction(om*weights[j],one*weights[q])),
                        swapped_weight_signed=float(inv))
    old=json.loads((WORK/"round2d-redteam.json").read_bytes())["inverse_defect"]["weighted"]
    assert best==Fraction(old["exact"]) and best_row==old["row"]
    assert all(t<Fraction(1,10**10) for t in results)
    print(f"PASS rows={DIM}, exact max={float(best):.15g} at {best_row}",flush=True)
    output=dict(rows=DIM,arcs=676,weights_repeat=4,weight_exponent=weight_exp,
                jacobian_exponent=jexp,column_histogram=dict(Counter(map(len,icols))),
                semantic_nnz=sum(map(len,icols)),csc_stored=len(val),
                products=sum(map(len,icols))*DIM,
                max_row=best_row,max_frac=str(best),outward_bound="1/10000000000",
                largest_max_row_column=maxcol,contrast=errors,
                parsed_block_sha=[sha256(raw1).hexdigest(),sha256(raw2).hexdigest()],
                original_exact_match=True,
                row_sum_digest=sha256("\n".join(map(str,results)).encode()).hexdigest())
    (HERE/"replay.json").write_text(json.dumps(output,indent=2)+"\n",encoding="utf8")


if __name__=="__main__":main()
