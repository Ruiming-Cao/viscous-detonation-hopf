from pathlib import Path
from fractions import Fraction
from decimal import Decimal
from zipfile import ZipFile
from struct import iter_unpack
import re, json
w=Path('work')
s=Path('outputs/LeftArcNodes.lean').read_text(encoding='utf8')
den=int(re.search(r'private def den : ℤ := (\d+)',s)[1])
rows=re.findall(r'^\s*\(!\[[^\]]+\],!\[([-\d,]+)\]\)',s,re.M)
with ZipFile(w/'round2d-frozen.npz') as f:t=f.read('trial.npy')
r=list(iter_unpack('<4d',t[10+int.from_bytes(t[8:10],'little'):]))
assert len(rows)==353 and all(Fraction(int(x),den)==Fraction(y) for f,p in zip(rows,r) for x,y in zip(f.split(','),p))
m=list(map(lambda a:round(Decimal(a)*10**20),json.loads((w/'round2q-four-diagnostic.json').read_text())['runs'][-1]['center_residual']))
vec=lambda l:'!['+','.join(map(str,l))+']'
vals=vec([vec(m[j:j+4]) for j in range(0,16,4)])
print(vals)
s='''import Round2qRecenter

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch

/-- Signed trial midpoints for the sixteen unshifted physical jumps. -/
def digits : Fin 4 → Fin 4 → ℤ := MID
def mid (j k : Fin 4) : ℚ := (digits j k : ℚ)/10^20
def termQ (q : Row) (j k : Fin 4) : ℚ := entry q (segmentRow (fourArc j) k)
def midAction (q : Row) : ℚ := (∑ j, ∑ k, termQ q j k*mid j k)/rowWeight q
def radius (q : Row) : ℚ := (∑ j, ∑ k, |termQ q j k| *(1/10^20))/rowWeight q
def shiftQ (k : Fin 4) : ℚ := ![366/10^18,404/10^18,0,0] k
def shiftAction (q : Row) : ℚ := (∑ k, termQ q 3 k*shiftQ k)/rowWeight q

theorem cast_shift (q : Row) : (shiftAction q : ℝ) = terminalShiftAction q := by
  unfold shiftAction terminalShiftAction
  push_cast
  congr 1
  apply Finset.sum_congr rfl
  intro k _
  change _ * ((shiftQ k : ℚ) : ℝ) = _ * terminalShift k
  congr 1
  fin_cases k <;> norm_num [shiftQ,terminalShift]

theorem mid_error (H : SegmentEndpoints) (p : NodeArray) (q : Row)
    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)| ≤ 1/10^20) :
    |fourJumpAction H p q - (midAction q : ℝ)| ≤ (radius q : ℝ) := by
  unfold fourJumpAction midAction radius
  push_cast
  rw [←sub_div,abs_div,abs_of_pos (show 0<(rowWeight q:ℝ) by exact_mod_cast rowWeight_pos q)]
  apply div_le_div_of_nonneg_right _ (by exact_mod_cast (rowWeight_pos q).le)
  rw [←Finset.sum_sub_distrib]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply Finset.sum_le_sum
  intro j _
  rw [←Finset.sum_sub_distrib]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply Finset.sum_le_sum
  intro k _
  change |(termQ q j k : ℝ)*_-(termQ q j k : ℝ)*_| ≤ _
  rw [←mul_sub,abs_mul]
  exact mul_le_mul_of_nonneg_left (h j k) (abs_nonneg _)

set_option maxHeartbeats 0 in
set_option maxRecDepth 24000 in
theorem row2705_values :
    midAction 2705 + radius 2705 < -(117/100 : ℚ) ∧
    |midAction 2705 - shiftAction 2705| + radius 2705 < (1/100 : ℚ) := by decide +kernel

/-- The analytic hypothesis is an explicit absolute tolerance for each real jump. -/
theorem row2705 (H : SegmentEndpoints) (p : NodeArray)
    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)| ≤ 1/10^20) :
    fourJumpAction H p 2705 < -(117/100 : ℝ) ∧
    |fourJumpAction (recenteredEndpoints H) p 2705| < 1/100 := by
  have he := mid_error H p 2705 h
  have v1 : (midAction 2705 : ℝ) + (radius 2705 : ℝ) < -(117/100 : ℝ) := by
    have v : ((midAction 2705 + radius 2705 : ℚ) : ℝ) < ((-(117/100) : ℚ) : ℝ) := by exact_mod_cast row2705_values.1
    push_cast at v
    exact v
  have v2 : |(midAction 2705 : ℝ) - (shiftAction 2705 : ℝ)| + (radius 2705 : ℝ) < (1/100 : ℝ) := by
    have v : ((|midAction 2705-shiftAction 2705| + radius 2705 : ℚ) : ℝ) < ((1/100 : ℚ) : ℝ) := by exact_mod_cast row2705_values.2
    push_cast at v
    exact v
  constructor
  · have he' := (abs_le.mp he).2
    linarith
  · rw [four_action_recentered,←cast_shift]
    calc
      _ = |(fourJumpAction H p 2705 - (midAction 2705 : ℝ)) + ((midAction 2705 : ℝ) - (shiftAction 2705 : ℝ))| := by congr 1; ring
      _ ≤ _ := abs_add_le _ _
      _ < _ := by linarith

#print axioms row2705
end HopfSpec.MixedReport.LastRow
'''
Path('outputs/Round2qDataLastRow.lean').write_text(s.replace('MID',vals),encoding='utf8')

