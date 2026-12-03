import LeftArcCalibrated

noncomputable section
open scoped BigOperators
namespace HopfSpec.LeftArc.WeightedBatch
open LeftArcNodes

abbrev Row := Fin 2708
abbrev Coeff := Matrix Row Row ℝ

/-- The first two residual rows are reserved for the left boundary. -/
def sourceRow (i : Fin 352) (k : Fin 4) : Row :=
  ⟨2+4*i.val+k.val, by have := i.isLt; have := k.isLt; omega⟩

theorem sourceRow_inj {i j : Fin 352} {k l : Fin 4} :
    sourceRow i k = sourceRow j l ↔ i=j ∧ k=l := by
  constructor
  · intro h
    have e := congrArg Fin.val h
    change 2+4*i.val+k.val = 2+4*j.val+l.val at e
    have := k.isLt
    have := l.isLt
    constructor <;> apply Fin.ext <;> omega
  · rintro ⟨rfl,rfl⟩
    rfl

def radius (i : Fin 352) (k : Fin 4) : ℝ :=
  let x := corrected i.castSucc
  let y := corrected i.succ
  |dyadicMatrix.mulVec x k-y k|+(564/10^15)*‖x‖+49600*‖x‖^2

def jump (U : NodeEvolution) (i : Fin 352) (k : Fin 4) : ℝ :=
  U (1/4) (corrected i.castSucc) k-corrected i.succ k

/-- Embed the given 1408 residuals at their complete-system column indices. -/
def embed (d : Fin 352 → Fin 4 → ℝ) (r : Row) : ℝ :=
  ∑ i, ∑ k, if sourceRow i k = r then d i k else 0

theorem embed_at (d : Fin 352 → Fin 4 → ℝ) (i : Fin 352) (k : Fin 4) :
    embed d (sourceRow i k) = d i k := by
  simp [embed,sourceRow_inj,ite_and]

theorem embed_outside (d : Fin 352 → Fin 4 → ℝ) {r : Row}
    (hr : r.val < 2 ∨ 1410 ≤ r.val) : embed d r = 0 := by
  have h (i : Fin 352) (k : Fin 4) : sourceRow i k ≠ r := by
    intro e
    have q := congrArg Fin.val e
    change 2+4*i.val+k.val = r.val at q
    have := i.isLt
    have := k.isLt
    omega
  simp [embed,h]

theorem mulVec_embed (A : Coeff) (d : Fin 352 → Fin 4 → ℝ) (q : Row) :
    A.mulVec (embed d) q = ∑ i, ∑ k, A q (sourceRow i k)*d i k := by
  classical
  change (∑ r, A q r*embed d r) = _
  simp only [embed,Finset.mul_sum,mul_ite,mul_zero]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  simp

def rowCost (A : Coeff) (q : Row) : ℝ :=
  ∑ i, ∑ k, |A q (sourceRow i k)| * radius i k

theorem propagated_le {U : NodeEvolution}
    (hd : ∀ i k, |jump U i k| ≤ radius i k) (A : Coeff) (q : Row) :
    |A.mulVec (embed (jump U)) q| ≤ rowCost A q := by
  rw [mulVec_embed]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (hd i k) (abs_nonneg _)

def cap (w : Row → ℝ) (q : Row) : ℝ := (223/1000)*w q

def scale (A : Coeff) (w : Row → ℝ) (q : Row) : ℝ :=
  if rowCost A q ≤ cap w q then 1 else cap w q / rowCost A q

def protect (A : Coeff) (w : Row → ℝ) : Coeff := fun q r =>
  if 2 ≤ r.val ∧ r.val < 1410 then scale A w q*A q r else A q r

theorem protect_source (A : Coeff) (w : Row → ℝ) (q : Row) (i : Fin 352) (k : Fin 4) :
    protect A w q (sourceRow i k) = scale A w q*A q (sourceRow i k) := by
  have := i.isLt
  have := k.isLt
  simp only [protect,sourceRow]
  rw [if_pos (by constructor <;> omega)]

theorem protect_outside (A : Coeff) (w : Row → ℝ) (q r : Row)
    (hr : r.val < 2 ∨ 1410 ≤ r.val) : protect A w q r = A q r := by
  exact if_neg (by omega)

theorem protect_eq_of_cost (A : Coeff) (w : Row → ℝ) (h : ∀ q, rowCost A q ≤ cap w q) :
    protect A w = A := by
  funext q r
  simp [protect,scale,h q]

theorem protected_cost (A : Coeff) (w : Row → ℝ) (hw : ∀ q, 0 < w q) (q : Row) :
    rowCost (protect A w) q ≤ cap w q := by
  have hc : 0 < cap w q := mul_pos (by norm_num) (hw q)
  have hs : 0 ≤ scale A w q := by
    unfold scale
    split_ifs with h
    · norm_num
    · exact div_nonneg hc.le (hc.trans (lt_of_not_ge h)).le
  have he : rowCost (protect A w) q = scale A w q*rowCost A q := by
    simp only [rowCost,protect_source,abs_mul,abs_of_nonneg hs,Finset.mul_sum,mul_assoc]
  rw [he]
  unfold scale
  split_ifs with h
  · simpa only [one_mul] using h
  · rw [div_mul_cancel₀ _ (ne_of_gt (hc.trans (lt_of_not_ge h)))]

/-- A physical witness and the original, unscaled matrix when all row budgets pass. -/
theorem calibrated_weighted (A : Coeff) (w : Row → ℝ) (hw : ∀ q, 0 < w q)
    (hA : ∀ q, rowCost A q ≤ cap w q) :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧
      ∀ q, |A.mulVec (embed (jump U)) q| / w q ≤ 223/1000 := by
  obtain ⟨U,hU,_,hd⟩ := calibrated_quarter_jumps
  exact ⟨U,hU,fun q => (div_le_iff₀ (hw q)).mpr ((propagated_le hd A q).trans (hA q))⟩

/-- The same guarantee for every candidate after the explicit per-row protection. -/
theorem calibrated_protected (A : Coeff) (w : Row → ℝ) (hw : ∀ q, 0 < w q) :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧
      ∀ q, |(protect A w).mulVec (embed (jump U)) q| / w q ≤ 223/1000 :=
  calibrated_weighted _ w hw (protected_cost A w hw)

#print axioms sourceRow_inj
#print axioms embed_at
#print axioms embed_outside
#print axioms mulVec_embed
#print axioms propagated_le
#print axioms protect_source
#print axioms protect_outside
#print axioms protect_eq_of_cost
#print axioms protected_cost
#print axioms calibrated_weighted
#print axioms calibrated_protected
end HopfSpec.LeftArc.WeightedBatch
