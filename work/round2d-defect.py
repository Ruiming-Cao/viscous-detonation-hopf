"""Exact weighted row sums of I-AJ for the frozen dyadic matrices."""
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
import argparse
import json
import numpy as np


WORK=Path(__file__).resolve().parent
SOURCE=WORK/'round2d-frozen.npz'
RESULT=WORK/'round2d-defect.json'


def fixed(x,bits):
    a,b=float(x).as_integer_ratio()
    shift=bits+1-b.bit_length()
    assert shift>=0
    return a<<shift


def run():
    with np.load(SOURCE,allow_pickle=False) as archive:
        data=dict(archive)
    manifest=json.loads((WORK/'round2d-freeze.json').read_text())
    assert all(sha256(arr.tobytes()).hexdigest()==manifest['sha256'][key] for key,arr in data.items())
    # A min exp >= -482, J min >= -96 and weight min >= -117.
    # fixed additionally checks the denominator of every entry.
    a_bits,j_bits,w_bits=536,150,171
    one=1<<(a_bits+j_bits)
    weights=[fixed(x,w_bits) for x in np.repeat(data['radii'],4)]
    inds,ptr=data['J_indices'],data['J_indptr']
    j_int=[fixed(x,j_bits) for x in data['J_data']]
    columns=[[(int(inds[k]),j_int[k]) for k in range(ptr[j],ptr[j+1])] for j in range(len(weights))]
    with (WORK/'round2b-burnt-coefficients.json').open(encoding='utf-8') as file:
        physical=json.load(file)
    M=[[Fraction(n,int(physical['M_denominator'])) for n in row] for row in physical['M_numerators']]
    def arc_gap(s,i):
        return sum(abs(M[i][j]-Fraction(dict(columns[4*s+j]).get(2+4*s+i,0),1<<j_bits)) for j in range(4))
    jac_gap=max((arc_gap(s,i),s,i) for s in range(352) for i in range(4))
    norm=Fraction(0)
    gain=Fraction(0)
    maxrow=-1
    row_sums=[]
    for i,row in enumerate(data['A']):
        a=[fixed(x,a_bits) for x in row]
        g=Fraction(sum(abs(x)*w for x,w in zip(a[2:2+4*352],weights)),(1<<a_bits)*weights[i])
        if g>gain:
            gain,gainrow=g,i
        # 5 nonzeros per standard column; integer products and sums are exact.
        e=0
        for j,col in enumerate(columns):
            value=(one if i==j else 0)-sum(a[k]*v for k,v in col)
            e+=abs(value)*weights[j]
        q=Fraction(e,one*weights[i])
        row_sums.append(e)
        if q>norm:
            norm,maxrow=q,i
    assert norm<Fraction(8,10**11)
    # Existing uniform quarter-arc bound plus the physical frozen-matrix gap.
    var=gain*(Fraction(1,140000)+Fraction(564,10**15)+jac_gap[0])
    assert gain<942 and var<Fraction(673,10**5)
    # Commit to all integer row numerators in canonical signed-decimal form;
    # denominator is 2^(a_bits+j_bits) times the corresponding integer weight.
    all_rows=sha256(('\n'.join(map(str,row_sums))+'\n').encode('ascii')).hexdigest()
    return dict(scope='All weighted row sums of I-A*J against the exact frozen numerical proxy J',
                fixed_point_bits=dict(A=a_bits,J=j_bits,radii=w_bits),
                raw_A_sha256=manifest['sha256']['A'],radii_sha256=manifest['sha256']['radii'],
                row_numerators_sha256=all_rows,rows=len(row_sums),argmax=maxrow,
                maximum=str(norm),approx=float(norm),uniform_upper='8/100000000000',
                first352=dict(absolute_weighted_gain=str(gain),gain_approx=float(gain),row=gainrow,
                    maximum_frozen_block_minus_M=str(jac_gap[0]),block_gap_approx=float(jac_gap[0]),
                    block_index=jac_gap[1],component=jac_gap[2],variation_budget=str(var),
                    variation_budget_approx=float(var),upper='673/100000'))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--write',action='store_true')
    args=parser.parse_args()
    result=run()
    if args.write:
        RESULT.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    assert json.loads(RESULT.read_text())==result
    print('rows:',result['rows'],'argmax:',result['argmax'],'max:',result['approx'],flush=True)
