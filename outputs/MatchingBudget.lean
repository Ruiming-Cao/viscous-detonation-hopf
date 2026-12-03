import MatchingShortcut

noncomputable section
open Metric
namespace HopfSpec

/-- Combine separately certified numerical center data, integration error,
and nonlinear variation on the shooting ball. All error bounds can be taken
after preconditioning, allowing cancellation between residual components. -/
theorem finite_matching_of_split_budgets {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] [FiniteDimensional ℝ E]
    {F : E → E} {J : E → E →L[ℝ] E} {c : E} {r : ℝ} (hr : 0 ≤ r)
    (A M : E →L[ℝ] E) (f₀ : E) (k : NNReal) (hk : k < 1)
    {y₀ y₁ z₀ z₁ z₂ : ℝ}
    (der : ∀ p ∈ closedBall c r, HasFDerivWithinAt F (J p) (closedBall c r) p)
    (residual : ‖A f₀‖ ≤ y₀) (residualError : ‖A (F c) - A f₀‖ ≤ y₁)
    (discreteDefect : ‖ContinuousLinearMap.id ℝ E - A.comp M‖ ≤ z₀)
    (centerError : ‖A.comp M - A.comp (J c)‖ ≤ z₁)
    (variation : ∀ p ∈ closedBall c r, ‖A.comp (J c) - A.comp (J p)‖ ≤ z₂)
    (centerFits : y₀+y₁ ≤ (1-(k:ℝ))*r) (jacFits : z₀+z₁+z₂ ≤ k) :
    Function.Bijective A ∧ (∃! p, p ∈ closedBall c r ∧ F p = 0) ∧
    ∀ p ∈ closedBall c r, Function.Bijective (J p) ∧
      ∀ v, (1-(k:ℝ))*‖v‖ ≤ ‖A‖*‖J p v‖ := by
  apply finite_matching_of_left_defect hr A k hk der
  · have split := norm_add_le (A (F c) - A f₀) (A f₀)
    rw [sub_add_cancel] at split
    linarith only [split,residual,residualError,centerFits]
  · intro p hp
    have triangle (P Q R : E →L[ℝ] E) : ‖P-R‖ ≤ ‖P-Q‖ + ‖Q-R‖ := by
      simpa only [dist_eq_norm] using dist_triangle P Q R
    calc
      ‖ContinuousLinearMap.id ℝ E - A.comp (J p)‖
          ≤ ‖ContinuousLinearMap.id ℝ E - A.comp (J c)‖ +
              ‖A.comp (J c) - A.comp (J p)‖ := triangle _ _ _
      _ ≤ (‖ContinuousLinearMap.id ℝ E - A.comp M‖ +
             ‖A.comp M - A.comp (J c)‖) + z₂ :=
        add_le_add (triangle _ _ _) (variation p hp)
      _ ≤ k := (add_le_add_right (add_le_add discreteDefect centerError) z₂).trans jacFits

#print axioms finite_matching_of_split_budgets
end HopfSpec
