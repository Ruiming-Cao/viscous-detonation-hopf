from pathlib import Path
from fractions import Fraction as F
import struct,json
h=Path(__file__).resolve().parent
w=h.parent
SA,SB,SW=535,149,169
K=2**704; N=2708
def ints(buf,s):
    vals=[]
    for x, in struct.iter_unpack('<d',buf):
        n,d=x.as_integer_ratio()
        assert (1<<s)%d==0
        vals.append(n*((1<<s)//d))
    return vals
def pack(xs):return sum(x*(K**i) for i,x in enumerate(xs))
def four(xs):return '⟨'+','.join(map(str,xs))+'⟩'
def save(n,s): (h/(n+'.lean')).write_text(s,encoding='utf8')
def chunks(xs,n):return [xs[i:i+n] for i in range(0,len(xs),n)]
weights=ints((w/'round2d-radii.f64le').read_bytes(),SW)
blocks=chunks(ints((w/'round2e-trial-blocks.f64le').read_bytes()+(w/'round2f-blocks.f64le').read_bytes(),SB),16)+[[0]*16]
left=[[F(6926553530299049,2**55),F(899261891084245,2**50),F(424470386609523,2**50),F(3852902181894855,2**53)],
      [0,0,F(-2790087226657107,2**53),F(8564172562615231,2**53)]]
init='namespace Lane\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n'
vals=[f'⟨{four([pack(x) for x in chunks(b,4)])},{wt}⟩' for wt,b in zip(weights,blocks)]
per=32
bn=chunks(vals,per);tb=['import Round2xLane',init]
for i,part in enumerate(bn):tb+= [f'def b{i} : List Block := [',',\n'.join(part)+']']
save('Round2xLaneTable','\n'.join(tb)+'\nend Lane\n')
raw=(w/'round2d-A.f64le').read_bytes()
for q in (20,2706):
    a=ints(raw[8*N*q:8*N*(q+1)],SA)
    row=chunks(a[2:2706],4)+[[0]*4];cols=[a[0]*int(x*(1<<SB))+a[1]*int(y*(1<<SB)) for x,y in zip(*left)]
    phase=pack([a[2706]*(1<<SB),0,0,0]);terminal=pack([0,0,a[2707]*(1<<SB),a[2707]*(1<<SB)])
    diag=(1<<(SA+SB))*K**(q%4)
    ctx=[pack(cols),phase,terminal,diag,q//4]
    cost=[]
    for n,b in enumerate(blocks):
        d=[(1<<(SA+SB))*(4*n+j==q)-sum(row[n][k]*b[4*k+j] for k in range(4))
           +(row[n-1][j]*(1<<SB) if n else -cols[j]) for j in range(4)]
        if n==672:d[0]-=a[2706]*(1<<SB)
        if n==676:
            for j in [2,3]:d[j]-=a[2707]*(1<<SB)
        assert all(-K//2<=x<K//2 for x in d)
        cost.append(sum(map(abs,d))*weights[n])
    if q==2706:assert F(sum(cost),weights[q//4]*(1<<(SA+SB)))==F(json.loads((w/'round2u-red'/'replay.json').read_bytes())['max_frac'])
    data=['import Round2xLaneTable',init,f'def inlet{q} : Inlet := {four(ctx)}']
    for i,ar in enumerate(chunks(row,per)):
        data +=[f'def a{q}b{i} : List Four := [',',\n'.join(four(x) for x in ar)+']']
    save(f'Round2xLaneRow{q}','\n'.join(data)+'\nend Lane\n')
    runs=[f'import Round2xLaneRow{q}',init]
    calls=[]
    for i in range(len(bn)):
        prev=0 if not i else pack(row[i*per-1])
        call=f'slice inlet{q} {i*per} ({prev}) a{q}b{i} b{i}'
        calls.append(call)
        runs +=[f'theorem s{q}_{i} : {call} = {sum(cost[i*per:i*per+per])} := by decide +kernel']
    save(f'Round2xLaneRun{q}','\n'.join(runs)+'\nend Lane\n')
    save(f'Round2xLaneAll{q}',f'import Round2xLaneRow{q}\n'+init+f'theorem full{q} : ('+'+\n'.join(calls)+f')={sum(cost)} := by decide +kernel\nend Lane\n')
    if q==2706:
        hdr='import Round2xLaneRun2706\nimport Round2uWorstRow\nopen scoped BigOperators\nnamespace HopfSpec.MixedReport.FrozenRows\nopen Lane LeftArc.WeightedBatch\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n'
        formula='('+'+\n'.join(calls)+')'
        names=','.join(f's2706_{i}' for i in range(len(bn)))
        den=weights[q//4]*(1<<(SA+SB))
        save('Round2xLaneCompare',hdr+f'theorem compressed_at_2706 : (∑ j : Row, |coeff 2706 j|) = (({formula}:ℕ):ℚ)/{den} := by\n  rw [RowKernel.sum2706_exact]\n  simp only [{names}]\n  decide +kernel\nend HopfSpec.MixedReport.FrozenRows\n')
