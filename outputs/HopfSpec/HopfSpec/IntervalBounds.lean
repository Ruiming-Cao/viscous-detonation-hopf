import Mathlib.Order.Interval.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith

namespace HopfSpec

/-- Nonempty intervals with exact rational endpoints. -/
abbrev QInterval := NonemptyInterval ℚ

def encloses (I : QInterval) (x : ℝ) : Prop := (I.fst : ℝ) ≤ x ∧ x ≤ (I.snd : ℝ)
def containedCheck (I J : QInterval) : Bool := decide (J.fst ≤ I.fst ∧ I.snd ≤ J.snd)

theorem containedCheck_sound {I J : QInterval} {x : ℝ} (h : containedCheck I J = true)
    (hx : encloses I x) : encloses J x := by
  obtain ⟨hl, hu⟩ := of_decide_eq_true h
  exact ⟨(by exact_mod_cast hl : (J.fst:ℝ) ≤ I.fst).trans hx.1,
    hx.2.trans (by exact_mod_cast hu)⟩

def boxAdd (I J : QInterval) : QInterval :=
  ⟨(I.fst+J.fst, I.snd+J.snd), add_le_add I.fst_le_snd J.fst_le_snd⟩

theorem boxAdd_sound {I J : QInterval} {x y : ℝ} (hx : encloses I x) (hy : encloses J y) :
    encloses (boxAdd I J) (x+y) := by
  simpa [encloses, boxAdd] using And.intro (add_le_add hx.1 hy.1) (add_le_add hx.2 hy.2)

def boxNeg (I : QInterval) : QInterval := ⟨(-I.snd,-I.fst), neg_le_neg I.fst_le_snd⟩

theorem boxNeg_sound {I : QInterval} {x : ℝ} (hx : encloses I x) :
    encloses (boxNeg I) (-x) := by
  simpa only [encloses, boxNeg, Rat.cast_neg] using And.intro (neg_le_neg hx.2) (neg_le_neg hx.1)

private def lowerProd {α : Type*} [LinearOrder α] [Mul α] (a b c d : α) :=
  min (min (a*c) (a*d)) (min (b*c) (b*d))
private def upperProd {α : Type*} [LinearOrder α] [Mul α] (a b c d : α) :=
  max (max (a*c) (a*d)) (max (b*c) (b*d))

def boxMul (I J : QInterval) : QInterval :=
  ⟨(lowerProd I.fst I.snd J.fst J.snd,upperProd I.fst I.snd J.fst J.snd),
    (min_le_left _ _).trans ((min_le_left _ _).trans
      ((le_max_left _ _).trans (le_max_left _ _)))⟩

private theorem scale_bounds (s : ℝ) {a x b : ℝ} (h₁ : a ≤ x) (h₂ : x ≤ b) :
    min (s*a) (s*b) ≤ s*x ∧ s*x ≤ max (s*a) (s*b) := by
  rcases le_total 0 s with hs|hs
  · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_left h₁ hs),
      (mul_le_mul_of_nonneg_left h₂ hs).trans (le_max_right _ _)⟩
  · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_left h₂ hs),
      (mul_le_mul_of_nonpos_left h₁ hs).trans (le_max_left _ _)⟩

theorem boxMul_sound {I J : QInterval} {x y : ℝ} (hx : encloses I x) (hy : encloses J y) :
    encloses (boxMul I J) (x*y) := by
  have hl := scale_bounds (I.fst:ℝ) hy.1 hy.2
  have hu := scale_bounds (I.snd:ℝ) hy.1 hy.2
  have hm := scale_bounds y hx.1 hx.2
  simp only [mul_comm y] at hm
  unfold encloses boxMul lowerProd upperProd
  push_cast
  exact ⟨(le_min ((min_le_left _ _).trans hl.1) ((min_le_right _ _).trans hu.1)).trans hm.1,
    hm.2.trans (max_le (hl.2.trans (le_max_left _ _)) (hu.2.trans (le_max_right _ _)))⟩

/-- A reciprocal certificate is accepted only on one side of zero. -/
def reciprocalCheck (I J : QInterval) : Bool :=
  decide ((0 < I.fst ∨ I.snd < 0) ∧ J.fst ≤ I.snd⁻¹ ∧ I.fst⁻¹ ≤ J.snd)

private theorem inv_between {l x u : ℝ} (hl : l ≤ x) (hu : x ≤ u) (h : 0 < l ∨ u < 0) :
    u⁻¹ ≤ x⁻¹ ∧ x⁻¹ ≤ l⁻¹ := by
  rcases h with h|h
  · exact ⟨inv_anti₀ (h.trans_le hl) hu, inv_anti₀ h hl⟩
  · have h₁ := inv_anti₀ (neg_pos.mpr h) (neg_le_neg hu)
    have h₂ := inv_anti₀ (neg_pos.mpr (hu.trans_lt h)) (neg_le_neg hl)
    simpa using And.intro h₁ h₂

theorem reciprocalCheck_sound {I J : QInterval} {x : ℝ} (h : reciprocalCheck I J = true)
    (hx : encloses I x) : encloses J x⁻¹ := by
  obtain ⟨hs,hl,hu⟩ := of_decide_eq_true h
  have hsign : 0 < (I.fst:ℝ) ∨ (I.snd:ℝ) < 0 := by exact_mod_cast hs
  have hi := inv_between hx.1 hx.2 hsign
  exact ⟨(by exact_mod_cast hl : (J.fst:ℝ) ≤ (I.snd:ℝ)⁻¹).trans hi.1,
    hi.2.trans (by exact_mod_cast hu)⟩

/-- The proposed endpoints are checked by squaring, with the correct root sign. -/
def sqrtCheck (I J : QInterval) : Bool :=
  decide (0 ≤ J.fst ∧ J.fst^2 ≤ I.fst ∧ I.snd ≤ J.snd^2)

theorem sqrtCheck_sound {I J : QInterval} {x : ℝ} (h : sqrtCheck I J = true)
    (hx : encloses I x) : encloses J (Real.sqrt x) := by
  obtain ⟨hn,hl,hu⟩ := of_decide_eq_true h
  have hn' : 0 ≤ (J.fst:ℝ) := by exact_mod_cast hn
  have hn'' : 0 ≤ (J.snd:ℝ) := by exact_mod_cast hn.trans J.fst_le_snd
  have hl' : (J.fst:ℝ)^2 ≤ x := (by exact_mod_cast hl : _ ≤ (I.fst:ℝ)).trans hx.1
  have hu' : x ≤ (J.snd:ℝ)^2 := hx.2.trans (by exact_mod_cast hu)
  exact ⟨by simpa [Real.sqrt_sq hn'] using Real.sqrt_le_sqrt hl',
    by simpa [Real.sqrt_sq hn''] using Real.sqrt_le_sqrt hu'⟩

end HopfSpec
