from pathlib import Path
from fractions import Fraction
from struct import iter_unpack
import json

here=Path(__file__).resolve().parent
work=here.parent
N=2708
q=2706
D=1<<1074
def dy(x):
    n,d=x.as_integer_ratio()
    return n*(D//d)
def words(b):
    return [dy(x) for x, in iter_unpack('<d',b)]
with (work/'round2d-A.f64le').open('rb') as frozen:
    frozen.seek(8*N*q)
    raw=frozen.read(8*N)
assert len(raw)==8*N
packed=here/'row2706.bin'
if packed.exists():
    assert packed.read_bytes()==raw
else:
    packed.write_bytes(raw)
row=words(raw)
w=words((work/'round2d-radii.f64le').read_bytes())
b=words((work/'round2e-trial-blocks.f64le').read_bytes()+(work/'round2f-blocks.f64le').read_bytes())
left=[[dy(float(Fraction(x,y))) for x,y in t] for t in [
    [(6926553530299049,2**55),(899261891084245,2**50),(424470386609523,2**50),(3852902181894855,2**53)],
    [(0,1),(0,1),(-2790087226657107,2**53),(8564172562615231,2**53)]]]
ticks=[]
for j in range(N):
    n,c=divmod(j,4)
    col=sum(row[2+4*n+k]*b[16*n+4*k+c] for k in range(4)) if n<676 else 0
    if n: col-=row[2+4*(n-1)+c]*D
    if n==672 and c==0: col+=row[2706]*D
    if n==676 and c>=2: col+=row[2707]*D
    if n==0: col+=row[0]*left[0][c]+row[1]*left[1][c]
    ticks.append(abs((w[q//4]*D*D if q==j else 0)-col*w[n]))
den=w[q//4]*D*D
assert Fraction(sum(ticks),den)==Fraction(json.loads((here/'replay.json').read_bytes())['max_frac'])

head='''open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.RowKernel
set_option maxHeartbeats 0
set_option maxRecDepth 4000
'''
ns='end HopfSpec.MixedReport.FrozenRows.RowKernel\n'
chunks=[]
for s in range(0,N,16):
    n=min(16,N-s)
    val=sum(ticks[s:s+n])
    tag=f'slice{s//16:03}'
    txt=f'theorem {tag} : sumFrom (ab packed2706 2706) {s} {n} = (0x{val:x}:ℤ) := by decide +kernel\n'
    chunks.append((s,n,val,tag,txt))
for g in range((len(chunks)+15)//16):
    (here/f'Round2uSlice{g:02}.lean').write_text('import Round2uRowKernel\n'+head+'\n'.join(c[4] for c in chunks[16*g:16*(g+1)])+ns,encoding='utf8')
(here/'Round2uSliceProbe.lean').write_text('import Round2uRowKernel\n'+head+chunks[-1][4]+chunks[90][4]+ns,encoding='utf8')
L=[f'import Round2uSlice{g:02}' for g in range(11)]+[head]
nodes=[c[:4] for c in chunks]
while len(nodes)>1:
    new=[]
    for k in range(0,len(nodes)-1,2):
        s,n,a,tag=nodes[k]
        t,m,b,u=nodes[k+1]
        z=f'sum{s}_{n+m}'
        L+= [f'theorem {z} : sumFrom (ab packed2706 2706) {s} {n+m} = (0x{a+b:x}:ℤ) := by',
             f'  have h := sumFrom_add (ab packed2706 2706) {s} {n} {m}',
             f'  norm_num only [Nat.reduceAdd] at h',
             f'  rw [{tag},{u}] at h',f'  exact h.trans (by decide +kernel)\n']
        new.append((s,n+m,a+b,z))
    if len(nodes)%2:new.append(nodes[-1])
    nodes=new
L.append(ns)
(here/'Round2uSum2706.lean').write_text('\n'.join(L),encoding='utf8')
frac=Fraction(sum(ticks),den)
final=f'''import Round2uRowBridge
import Round2uSum2706
{head}
theorem sum2706_exact : (∑ j : LeftArc.WeightedBatch.Row, |coeff 2706 j|) =
    ({frac.numerator}:ℚ)/{frac.denominator} := by
  rw [sum_eq]
  change ((sumFrom (ab FrozenMatching.packedA[2706]! 2706) 0 2708 : ℤ):ℚ) /
    (IntCheck.denominator 2706 : ℚ) = _
  rw [←raw_row_identity]
  rw [sum0_2708]
  decide +kernel

theorem sum2706_bounds :
    (75131794371646:ℚ)/10^24 < (∑ j : LeftArc.WeightedBatch.Row, |coeff 2706 j|) ∧
    (∑ j : LeftArc.WeightedBatch.Row, |coeff 2706 j|) < (75131794371647:ℚ)/10^24 := by
  rw [sum2706_exact]
  decide +kernel
{ns}'''
(here/'Round2uWorstRow.lean').write_text(final,encoding='utf8')
