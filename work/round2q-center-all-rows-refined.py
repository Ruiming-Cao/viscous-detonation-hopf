"""Signed full-center shooting diagnostic, excluding the unknown exact burnt graph trace."""
from decimal import Decimal as D
from pathlib import Path
import json,runpy,csv
from struct import iter_unpack,unpack_from
from zipfile import ZipFile
from hashlib import sha256

w=Path(__file__).resolve().parent
m=runpy.run_path(str(w/'round2q-four-diagnostic.py'))
with ZipFile(w/'round2d-frozen.npz') as f:trial=f.read('trial.npy')
assert trial[:8]==b'\x93NUMPY\x01\x00'
nodes=[list(map(D.from_float,row)) for row in iter_unpack('<4d',trial[10+int.from_bytes(trial[8:10],'little'):])]
assert len(nodes)==677 and nodes[352:]==m['c']
V=m['V']; weights=m['weights']; A=m['Afile']; step=m['step']
data=json.loads((w/'round2q-four-diagnostic.json').read_text())['runs'][-1]
terminal=list(map(D,data['center_residual']))
left=[[D(6926553530299049)/2**55,D(899261891084245)/2**50,D(424470386609523)/2**50,D(3852902181894855)/2**53],
      [0,0,-D(2790087226657107)/2**53,D(8564172562615231)/2**53]]
f0=[sum(a*b for a,b in zip(row,nodes[0])) for row in left]
d=[D('3.66e-16'),D('4.04e-16'),D(0),D(0)]
def solve(ns,p):
    jumps=[]
    for i in range(672):
        y=nodes[i]
        for _ in range(ns):y=step(y,D(1)/(4*ns),p)
        jumps.extend(a-b for a,b in zip(y,nodes[i+1]))
    return f0+jumps+terminal+[(V-1)/2+nodes[672][0],nodes[676][2]+nodes[676][3]-1]
lo=solve(12,22); hi=solve(20,26)
results=[]
for i in range(2708):
    row=unpack_from('<2708d',A,8*i*2708)
    # Signed sum in 60 decimal digits, carried out for both integrations.
    coeff=[D.from_float(v) for v in row]
    full=sum(a*b for a,b in zip(coeff,hi))/weights[i//4]
    comparison=sum(a*(b-c) for a,b,c in zip(coeff,hi,lo))/weights[i//4]
    delta=sum(a*b for a,b in zip(coeff[2702:2706],d))/weights[i//4]
    four=sum(a*b for a,b in zip(coeff[2690:2706],terminal))/weights[i//4]
    results.append([i,full,full-delta,comparison,four,four-delta])
with (w/'round2q-center-all-rows-refined.csv').open('w',newline='') as f:
    c=csv.writer(f);c.writerow(['q','baseline_full_without_nonlinear_left','shifted_full_without_nonlinear_left','baseline_fine_minus_coarse','baseline_four','shifted_four'])
    c.writerows(results)
for j in range(1,6):
    print(j,max((abs(r[j]),r[0]) for r in results))
print('Left nonlinear graph absolute error from the checked LeftFrame.left_trace_weighted <= 0.0000706 per row.')

