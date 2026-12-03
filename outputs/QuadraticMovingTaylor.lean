import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
open Set
namespace HopfSpec.MovingTaylor

/-- The stored coefficients are scaled to a full substep of width h. -/
def coefficient (f : ℝ → ℝ) (h : ℝ) (j : ℕ) (t : ℝ) : ℝ :=
  iteratedDerivWithin j f (Icc 0 h) t * h^j / (j.factorial:ℝ)

/-- The integration recurrence applies at the initial endpoint as well as
    throughout the rectangle used for the Lagrange remainder. -/
theorem coefficient_of_ode {h : ℝ} (hh : 0 < h) {f g : ℝ → ℝ}
    (ode : ∀ s ∈ Icc 0 h, HasDerivWithinAt f (g s) (Icc 0 h) s)
    (n : ℕ) {t : ℝ} (ht : t ∈ Icc 0 h) :
    coefficient f h (n+1) t = h / (n+1:ℝ) * coefficient g h n t := by
  have unique := uniqueDiffOn_Icc hh
  have eqn : EqOn (derivWithin f (Icc 0 h)) g (Icc 0 h) :=
    fun s hs => (ode s hs).derivWithin (unique s hs)
  unfold coefficient
  rw [iteratedDerivWithin_succ', iteratedDerivWithin_congr (n:=n) eqn ht,
    Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ, pow_succ]
  simp only [div_eq_mul_inv, mul_inv_rev]
  ring

/-- Each component of a state or variational solution can use a different
    Lagrange point. The last interval must therefore hold on the entire step. -/
theorem endpoint_enclosure {n : ℕ} {h : ℝ} (hh : 0<h) {f : ℝ → ℝ}
    (smooth : ContDiffOn ℝ n f (Icc 0 h))
    (highest : DifferentiableOn ℝ (iteratedDerivWithin n f (Icc 0 h)) (Ioo 0 h))
    (lo hi : ℕ → ℝ)
    (start : ∀ j≤n, coefficient f h j 0 ∈ Icc (lo j) (hi j))
    (tube : ∀ t∈Ioo 0 h, coefficient f h (n+1) t ∈ Icc (lo (n+1)) (hi (n+1))) :
    f h ∈ Icc (∑ j ∈ Finset.range (n+2), lo j) (∑ j ∈ Finset.range (n+2), hi j) := by
  obtain ⟨t,ht,e⟩ := taylor_mean_remainder_lagrange hh smooth highest
  have poly : taylorWithinEval f n (Icc 0 h) 0 h =
      ∑ j ∈ Finset.range (n+1), coefficient f h j 0 := by
    rw [taylor_within_apply]
    apply Finset.sum_congr rfl
    intro j _
    simp only [coefficient,sub_zero,smul_eq_mul,div_eq_mul_inv]
    ring
  rw [sub_zero,poly] at e
  change f h-_ = coefficient f h (n+1) t at e
  have low := Finset.sum_le_sum (s:=Finset.range (n+1)) (fun j hj =>
    (start j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))).1)
  have high := Finset.sum_le_sum (s:=Finset.range (n+1)) (fun j hj =>
    (start j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))).2)
  rw [Finset.sum_range_succ lo (n+1),Finset.sum_range_succ hi (n+1)]
  exact ⟨by linarith only [low,(tube t ht).1,e],by linarith only [high,(tube t ht).2,e]⟩

#print axioms endpoint_enclosure
#print axioms coefficient_of_ode
end HopfSpec.MovingTaylor
