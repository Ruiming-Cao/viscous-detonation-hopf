import Round2ySpeciesMax
noncomputable section
open Set Filter Topology
open scoped ContDiff
namespace HopfSpec.SpeciesMax

theorem lift_profile {A : ℝ} (ha : 0<A) {W : ℝ → ProfilePoint}
    (ode : ∀ t, HasDerivAt W (profileField A (W t)) t)
    (left : Tendsto W atBot (𝓝 burntPoint)) (right : Tendsto W atTop (𝓝 freshPoint))
    (vol : ∀ t, 0<W t 0) (energy : ∀ t, 0<W t 1) :
    isProfile A (fun t => liftProfilePoint (W t)) := by
  have smooth : ContDiff ℝ ∞ W := by
    apply contDiff_infty.mpr
    intro n
    induction n with
    | zero => exact contDiff_zero.mpr (continuous_iff_continuousAt.mpr fun t => (ode t).continuousAt)
    | succ n ih =>
      rw [Nat.cast_succ]
      apply contDiff_succ_iff_deriv.mpr
      refine ⟨fun t => (ode t).differentiableAt,by simp,?_⟩
      have d : deriv W = (profileField A) ∘ W := funext fun t => (ode t).deriv
      rw [d]
      apply contDiff_iff_contDiffAt.mpr
      exact fun t => ((ig_profile_smooth ha (vol t)).of_le (by norm_cast; exact le_top)).comp t ih.contDiffAt
  have lift_smooth : ContDiff ℝ ∞ liftProfilePoint := by
    apply contDiff_pi.mpr
    intro i
    have X (k : Fin 4) : ContDiff ℝ ∞ (fun w : ProfilePoint => w k) := contDiff_apply ℝ ℝ k
    have C : ContDiff ℝ ∞ (fun _ : ProfilePoint => (1:ℝ)) := contDiff_const
    fin_cases i
    · exact X 0
    · exact C.sub (X 0)
    · exact (X 1).add (((C.sub (X 0)).pow 2).div_const 2)
    · exact X 2
  have fr : liftProfilePoint freshPoint = fresh := by
    ext i; fin_cases i <;> simp [liftProfilePoint,freshPoint,fresh]
  have ends := physical ha.le ode left right
  refine ⟨lift_smooth.comp smooth,⟨?_,?_⟩,?_,?_⟩
  · exact lift_smooth.continuous.continuousAt.tendsto.comp left
  · rw [←fr]
    exact lift_smooth.continuous.continuousAt.tendsto.comp right
  · intro t
    obtain ⟨z,j,w⟩ := ends.1 t
    refine ⟨vol t,?_,z,by change W t 2 ≤ 1; linarith⟩
    simpa [internal,liftProfilePoint] using energy t
  · intro t
    exact profileField_stationary (l:=t-1) (r:=t+1) (fun x _ => (ode x).hasDerivWithinAt)
      (fun x _ => vol x) ⟨by linarith,by linarith⟩

end HopfSpec.SpeciesMax
