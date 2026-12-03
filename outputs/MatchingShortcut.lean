import PlanReduction

noncomputable section
open Metric
namespace HopfSpec

/-- A one-sided contraction defect already certifies the preconditioner in
finite dimensions. Both the unknowns and the residuals use the same space. -/
theorem finite_matching_of_left_defect {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] [FiniteDimensional ℝ E]
    {F : E → E} {J : E → E →L[ℝ] E} {c : E} {r : ℝ} (hr : 0 ≤ r)
    (A : E →L[ℝ] E) (k : NNReal) (hk : k < 1)
    (der : ∀ p ∈ closedBall c r, HasFDerivWithinAt F (J p) (closedBall c r) p)
    (center : ‖A (F c)‖ ≤ (1-(k:ℝ))*r)
    (jac : ∀ p ∈ closedBall c r,
      ‖ContinuousLinearMap.id ℝ E - A.comp (J p)‖ ≤ (k:ℝ)) :
    Function.Bijective A ∧ (∃! p, p ∈ closedBall c r ∧ F p = 0) ∧
    ∀ p ∈ closedBall c r, Function.Bijective (J p) ∧
      ∀ v, (1-(k:ℝ))*‖v‖ ≤ ‖A‖*‖J p v‖ := by
  let M := A.comp (J c)
  have defect := jac c (mem_closedBall_self hr)
  have inj : Function.Injective M := by
    intro x y eqn
    have zero : M (x-y)=0 := by rw [map_sub,eqn,sub_self]
    have bound := ((ContinuousLinearMap.id ℝ E - M).le_opNorm (x-y)).trans
      (mul_le_mul_of_nonneg_right defect (norm_nonneg _))
    rw [ContinuousLinearMap.sub_apply, ContinuousLinearMap.id_apply, zero, sub_zero] at bound
    by_contra h
    exact (not_lt_of_ge bound) (mul_lt_of_lt_one_left
      (norm_pos_iff.mpr (sub_ne_zero.mpr h)) (NNReal.coe_lt_coe.mpr hk))
  have onto : Function.Surjective A := by
    intro y
    obtain ⟨x,hx⟩ := LinearMap.surjective_of_injective (f:=M.toLinearMap) inj y
    exact ⟨J c x,hx⟩
  have bij : Function.Bijective A :=
    ⟨(LinearMap.injective_iff_surjective (f:=A.toLinearMap)).mpr onto,onto⟩
  let equiv := (LinearEquiv.ofBijective A.toLinearMap bij).toContinuousLinearEquiv
  have same : equiv.toContinuousLinearMap=A := ContinuousLinearMap.ext fun _ => rfl
  refine ⟨bij,?_⟩
  simpa only [same] using finite_matching_certificate hr equiv k hk der center
    (fun p hp => by rw [same]; exact jac p hp)

#print axioms finite_matching_of_left_defect
end HopfSpec
