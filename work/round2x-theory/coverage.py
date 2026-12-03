"""Coverage of unsigned envelopes on the pinned CSC matrix, using exact integer comparisons."""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import ctypes
import json
import os
import runpy
import struct
import time
import zipfile

here = Path(__file__).resolve().parent
work = here.parent
old = runpy.run_path(str(work/"round2u-red"/"replay.py"))
N = 2708
start = time.monotonic()
if os.name == "nt":
    os_api = ctypes.windll.kernel32
    os_api.GetCurrentProcess.restype = ctypes.c_void_p
    os_api.SetPriorityClass.argtypes = [ctypes.c_void_p,ctypes.c_uint32]
    lowered = bool(os_api.SetPriorityClass(os_api.GetCurrentProcess(), 0x4000))
pins = json.loads((work/"round2d-freeze.json").read_text())["sha256"]
raw = (work/"round2d-A.f64le").read_bytes()
assert sha256(raw).hexdigest() == pins["A"]
weights, we = old["scale_row"](old["doubles"]("round2d-radii.f64le", pins, "radii"))
w = [v for v in weights for _ in range(4)]
with zipfile.ZipFile(work/"round2d-frozen.npz") as store:
    arrays = []
    for k, fmt in [("J_data","d"), ("J_indices","i"), ("J_indptr","i")]:
        arr, dig = old["npy"](store, k, fmt)
        assert dig == pins[k]
        arrays.append(arr)
data, ix, ptr = arrays
jac, je = old["scale_row"](data)
columns = [[(ix[k],jac[k]*w[j]) for k in range(ptr[j],ptr[j+1])] for j in range(N)]
def tiles(width):
    out=[]
    for a in range(0,N,width):
        b=min(a+width,N)
        ids=sorted({r for c in columns[a:b] for r,_ in c})
        bound=max(sum(abs(v) for _,v in c) for c in columns[a:b])
        nk=sum(len(c) for c in columns[a:b])
        out.append((a,b,ids,bound,nk))
    return out
tile_sets={k:tiles(k) for k in (16,64,256)}
colcap=100000
counts=Counter()
sample={}
witness={}
box_counts=Counter()
batch_hits={m:[0]*len(tile_sets[16]) for m in [4,16,32]}
for q,row in enumerate(struct.iter_unpack("<2708d",raw)):
    if q % 32 == 0:
        time.sleep(0.05)
    ar,ae=old["scale_row"](row)
    aa=list(map(abs,ar))
    den=(1<<(ae+je))*w[q]
    row_hits=0
    ranked=[]
    for width,tt in tile_sets.items():
        for idx,(a,b,ids,v,nk) in enumerate(tt):
            z=max(aa[r] for r in ids)
            can=(not a<=q<b)
            safe=can and z*v*colcap<=den
            epass=can and (not z or (1<<z.bit_length())*v*colcap<=den)
            key=str(width)
            counts["blocks_total"+key]+=1
            counts["blocks_exactmax"+key]+=safe
            counts["blocks_pow2"+key]+=epass
            if epass:
                counts["cols_pow2_"+key]+=b-a
                counts["avoided_products_"+key]+=nk
            if width!=16:
                continue
            row_hits+=epass
            if can:
                per_position=((1<<z.bit_length())*v if z else 0)
                ranked.append((per_position,b-a,nk))
            for m in batch_hits:
                batch_hits[m][idx]+=epass
                if (q+1)%m==0 or q==N-1:
                    height=q%m+1
                    box_counts[f"{m}_total"]+=1
                    if batch_hits[m][idx]==height:
                        box_counts[f"{m}_pass"]+=1
                        box_counts[f"{m}_positions"]+=height*(b-a)
                    batch_hits[m][idx]=0
            if epass:
                counts["per_col_sum_pass"]+=b-a
                continue
            for j in range(a,b):
                if j==q:
                    continue
                pos=sum(abs(ar[r]*v) for r,v in columns[j])
                if pos*colcap<=den:
                    counts["per_col_sum_pass"]+=1
                elif q==2706 and j==2703:
                    signed=-sum(ar[r]*v for r,v in columns[j])
                    witness=dict(q=q,j=j,unsigned=float(Fraction(pos,den)),signed=float(Fraction(signed,den)),
                                 unsigned_exact=str(Fraction(pos,den)),signed_exact=str(Fraction(signed,den)))
    coarse_sum=0
    for cost,length,products in sorted(ranked):
        if (coarse_sum+cost*length)*1000<=37*den:
            coarse_sum+=cost*length
            counts['adaptive_cols']+=length
            counts['adaptive_products']+=products
            counts['adaptive_blocks']+=1
    if q in (0,1,100,1354,2706,2707):
        sample[q]=row_hits
out=dict(below_normal_priority=lowered if os.name=="nt" else None,rows=N,columns=N,per_column_tolerance="1/100000",uniform_row_bound="2708/100000",adaptive_row_bound="37/1000+2708/1000000",
         total_products=N*len(jac),counts=dict(counts),row_slab_tiles_16=dict(box_counts),
         example_16_tile_pass_counts=sample,cancellation=witness,seconds=time.monotonic()-start,
         exact_inputs={k:pins[k] for k in ("A","radii","J_data","J_indptr","J_indices")})
(here/"coverage.json").write_text(json.dumps(out,indent=2)+"\n",encoding="utf8")
print(json.dumps({k:out[k] for k in ("counts","row_slab_tiles_16","example_16_tile_pass_counts","seconds")}))
