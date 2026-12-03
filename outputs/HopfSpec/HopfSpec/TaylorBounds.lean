import HopfSpec.IntervalBounds
import Mathlib.Data.Complex.Exponential
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Data.Rat.BigOperators

open Set
open scoped BigOperators
namespace HopfSpec

private def expPartial (q : ℚ) (n : ℕ) : ℚ :=
  ∑ j ∈ Finset.range n, q^j / (j.factorial : ℚ)
private def expTail (q : ℚ) (n : ℕ) : ℚ :=
  |q|^n * ((n.succ:ℚ) / ((n.factorial:ℚ)*n))

private theorem expPartial_bound (q : ℚ) {n : ℕ} (hq : |q| ≤ 1) (hn : 0 < n) :
    |Real.exp (q:ℝ) - (expPartial q n : ℝ)| ≤ (expTail q n : ℝ) := by
  unfold expPartial expTail
  push_cast
  simpa only [Nat.cast_succ] using Real.exp_bound (x := (q:ℝ)) (by exact_mod_cast hq) hn

private def scaledExpLo (q : ℚ) (m n : ℕ) :=
  (max 0 (expPartial (q/m) n - expTail (q/m) n))^m
private def scaledExpHi (q : ℚ) (m n : ℕ) :=
  (expPartial (q/m) n + expTail (q/m) n)^m

private theorem scaledExp_bounds (q : ℚ) {m n : ℕ} (hm : 0 < m) (hn : 0 < n)
    (hq : |q/(m:ℚ)| ≤ 1) :
    (scaledExpLo q m n : ℝ) ≤ Real.exp (q:ℝ) ∧ Real.exp (q:ℝ) ≤ (scaledExpHi q m n : ℝ) := by
  let t : ℚ := q/m
  obtain ⟨hl,hu⟩ := abs_le.mp (expPartial_bound t hq hn)
  have he : (m:ℝ)*(t:ℝ) = (q:ℝ) := by
    dsimp [t]
    push_cast
    field_simp [show (m:ℝ) ≠ 0 by exact_mod_cast hm.ne']
  have he' : Real.exp (q:ℝ) = (Real.exp (t:ℝ))^m :=
    (congrArg Real.exp he.symm).trans (Real.exp_nat_mul _ _)
  have hlo : max 0 ((expPartial t n:ℝ)-(expTail t n:ℝ)) ≤ Real.exp (t:ℝ) :=
    max_le (Real.exp_pos _).le (by linarith only [hl])
  have hhi : Real.exp (t:ℝ) ≤ (expPartial t n:ℝ)+(expTail t n:ℝ) := by linarith only [hu]
  rw [he']
  constructor
  · exact_mod_cast (pow_le_pow_left₀ (le_max_left _ _) hlo m)
  · exact_mod_cast (pow_le_pow_left₀ (Real.exp_pos _).le hhi m)

/-- Independent rational endpoint checks. m reduces the argument; n is the
number of Taylor terms. Invalid reduction or zero Taylor order is rejected. -/
def expCheck (I J : QInterval) (m n : ℕ) : Bool :=
  decide (0 < m ∧ 0 < n ∧ |I.fst/(m:ℚ)| ≤ 1 ∧ |I.snd/(m:ℚ)| ≤ 1 ∧
    J.fst ≤ scaledExpLo I.fst m n ∧ scaledExpHi I.snd m n ≤ J.snd)

theorem expCheck_sound {I J : QInterval} {m n : ℕ} {x : ℝ}
    (h : expCheck I J m n = true) (hx : encloses I x) : encloses J (Real.exp x) := by
  obtain ⟨hm,hn,h₁,h₂,hlo,hhi⟩ := of_decide_eq_true h
  exact ⟨(by exact_mod_cast hlo : (J.fst:ℝ) ≤ (scaledExpLo I.fst m n:ℝ)).trans
      ((scaledExp_bounds I.fst hm hn h₁).1.trans (Real.exp_le_exp.mpr hx.1)),
    (Real.exp_le_exp.mpr hx.2).trans ((scaledExp_bounds I.snd hm hn h₂).2.trans
      (by exact_mod_cast hhi))⟩

/-- h is an upper bound for the step length; M bounds the (n+1)-st derivative.
The denominator n! matches mathlib's vector-valued Taylor inequality. -/
def taylorCheck (n : ℕ) (M h ε : ℚ) : Bool :=
  decide (0 ≤ M ∧ 0 ≤ h ∧ M*h^(n+1)/(n.factorial:ℚ) ≤ ε)

theorem taylorCheck_sound {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {n : ℕ} {M h ε : ℚ} {a b x : ℝ} {f : ℝ → E}
    (hc : taylorCheck n M h ε = true) (hab : a ≤ b) (hstep : b-a ≤ (h:ℝ))
    (hf : ContDiffOn ℝ (n+1) f (Icc a b)) (hx : x ∈ Icc a b)
    (hM : ∀ y ∈ Icc a b, ‖iteratedDerivWithin (n+1) f (Icc a b) y‖ ≤ (M:ℝ)) :
    ‖f x - taylorWithinEval f n (Icc a b) a x‖ ≤ (ε:ℝ) := by
  obtain ⟨hM₀,_,he⟩ := of_decide_eq_true hc
  apply (taylor_mean_remainder_bound hab hf hx hM).trans
  calc
    _ ≤ (M:ℝ)*(h:ℝ)^(n+1)/(n.factorial:ℝ) := by
      gcongr
      · exact sub_nonneg.mpr hx.1
      · exact (sub_le_sub_right hx.2 a).trans hstep
    _ ≤ (ε:ℝ) := by exact_mod_cast he

end HopfSpec
