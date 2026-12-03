import TransitionFieldRemainder

noncomputable section
open Set Metric
namespace HopfSpec.TransitionQuarter
open LeftArc

def slowRate : ℝ := 427/1000
def slowPath (x : ProfilePoint) (t : ℝ) := Real.exp (slowRate*t) • x

theorem slow_factor_bound {t : ℝ} (ht : t ∈ quarter) :
    Real.exp (slowRate*t) ≤ 9/8 :=
  (Real.exp_le_exp.mpr (by dsimp [slowRate]; linarith only [ht.2] :
    slowRate*t ≤ 427/4000)).trans
    (by simpa using (expCheck_sound (I := NonemptyInterval.pure (427/4000))
      (J := ⟨(0,9/8),by decide +kernel⟩) (m := 4) (n := 10) (by decide +kernel)
      (x := (427/4000:ℝ)) ⟨by norm_num,by norm_num⟩).2)

private theorem slow_deriv (x : ProfilePoint) (t : ℝ) :
    HasDerivAt (slowPath x) (Real.exp (slowRate*t) • (slowRate • x)) t := by
  simpa only [slowPath,id_eq,mul_one,smul_smul] using
    (((hasDerivAt_id t).const_mul slowRate).exp.smul_const x)

/-- Continuous-time enclosure about a scalar exponential along an archived direction. -/
theorem slow_shadow {u : ℝ → ProfilePoint} {x : ProfilePoint} (initial : u 0=x)
    (ode : solvesOn (fun _ => baseField) u 0 (1/4)) (hx : ‖x‖ ≤ 1/10^6)
    (inside : ∀ t ∈ quarter, ‖u t‖ ≤ 1/10000)
    (direction : ‖baseMatrix x-slowRate • x‖ ≤ ‖x‖/500)
    (xu : |x 0| ≤ 1/4*‖x‖) (xe : |x 1| ≤ 3/5*‖x‖) (xj : |x 3| ≤ 1/3*‖x‖)
    {t : ℝ} (ht : t ∈ quarter) : ‖u t-slowPath x t‖ ≤ ‖x‖/64 := by
  let a s := Real.exp (slowRate*s)
  have pos s : 0 ≤ a s := (Real.exp_pos _).le
  have psize s (hs : s ∈ quarter) : ‖slowPath x s‖ ≤ 9/8*‖x‖ := by
    simpa only [slowPath,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)] using
      mul_le_mul_of_nonneg_right (slow_factor_bound hs) (norm_nonneg x)
  have pathDef s (hs : s ∈ quarter) :
      dist (a s • (slowRate • x)) (baseField (slowPath x s)) ≤ ‖x‖/320 := by
    have gap : ‖a s • (slowRate • x)-baseMatrix (slowPath x s)‖ ≤ 9/8*(‖x‖/500) := by
      change ‖a s • (slowRate • x)-baseMatrix (a s • x)‖ ≤ _
      rw [map_smul,←smul_sub,norm_smul,Real.norm_eq_abs,abs_of_nonneg (pos s),norm_sub_rev]
      exact mul_le_mul (slow_factor_bound hs) direction (norm_nonneg _) (by norm_num)
    have pc (k : Fin 4) {b : ℝ} (hb : |x k| ≤ b) :
        |slowPath x s k| ≤ 9/8*b := by
      simp only [slowPath,Pi.smul_apply,smul_eq_mul,abs_mul,abs_of_pos (Real.exp_pos _)]
      exact mul_le_mul (slow_factor_bound hs) hb (abs_nonneg _) (by norm_num)
    have rem := field_in_direction_tube (y:=slowPath x s) (r:=‖x‖) (norm_nonneg x) (hx.trans (by norm_num))
      (by linarith only [psize s hs,norm_nonneg x])
      (by linarith only [pc 0 xu,norm_nonneg x])
      (by linarith only [pc 1 xe,norm_nonneg x])
      (by linarith only [pc 3 xj,norm_nonneg x])
    have tri := norm_sub_le_norm_sub_add_norm_sub (a s • (slowRate • x)) (baseMatrix (slowPath x s)) (baseField (slowPath x s))
    rw [norm_sub_rev (baseMatrix _) (baseField _)] at tri
    rw [dist_eq_norm]
    nlinarith only [tri,gap,rem,mul_le_mul_of_nonneg_right hx (norm_nonneg x),norm_nonneg x]
  have gr := dist_le_of_approx_trajectories_ODE_of_mem (v := fun _ => baseField)
    (s := fun _ => closedBall (0:ProfilePoint) (1/10000)) (a := 0) (b := 1/4)
    (fun _ _ => baseField_lip_on (by norm_num) le_rfl)
    (fun s hs => (ode s hs).continuousWithinAt)
    (fun s hs => (ode s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (fun _ _ => (dist_self _).le)
    (fun s hs => mem_closedBall_zero_iff.mpr (inside s (Ico_subset_Icc_self hs)))
    (fun s _ => (slow_deriv x s).continuousAt.continuousWithinAt)
    (fun s _ => (slow_deriv x s).hasDerivWithinAt)
    (fun s hs => pathDef s (Ico_subset_Icc_self hs))
    (fun s hs => mem_closedBall_zero_iff.mpr ((psize s (Ico_subset_Icc_self hs)).trans
      (by linarith only [hx])))
    (δ := 0) (by simp [initial,slowPath]) t ht
  have eg := (Real.exp_le_exp.mpr (by linarith only [ht.2] : 17*t≤17/4)).trans
    (expCheck_sound (I:=NonemptyInterval.pure (17/4)) (J:=⟨(0,71),by decide⟩)
      (m:=8) (n:=12) (by decide +kernel) (x:=(17/4:ℝ)) ⟨by norm_num,by norm_num⟩).2
  change Real.exp (17*t) ≤ 71 at eg
  simp only [dist_eq_norm,gronwallBound_of_K_ne_0 (by norm_num : (17:ℝ) ≠ 0),zero_mul,zero_add,sub_zero,
    NNReal.coe_ofNat] at gr
  nlinarith only [gr,mul_le_mul_of_nonneg_right eg (norm_nonneg x),norm_nonneg x]

theorem directional_center_error {u : ℝ → ProfilePoint} {x : ProfilePoint} (initial : u 0=x)
    (ode : solvesOn (fun _ => baseField) u 0 (1/4)) (hx : ‖x‖ ≤ 1/10^6)
    (inside : ∀ t ∈ quarter, ‖u t‖ ≤ 1/10000)
    (direction : ‖baseMatrix x-slowRate • x‖ ≤ ‖x‖/500)
    (xu : |x 0| ≤ 1/4*‖x‖) (xe : |x 1| ≤ 3/5*‖x‖) (xj : |x 3| ≤ 1/3*‖x‖)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    {t : ℝ} (ht : t ∈ quarter) : ‖u t-L t x‖ ≤ 48*‖x‖^2 := by
  have residual s (hs : s ∈ quarter) : ‖baseField (u s)-baseMatrix (u s)‖ ≤ 12*‖x‖^2 := by
    have err := slow_shadow initial ode hx inside direction xu xe xj hs
    unfold slowPath at err
    have size := norm_le_norm_add_norm_sub (slowPath x s) (u s)
    rw [norm_sub_rev,slowPath,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)] at size
    have coords (k : Fin 4) {b : ℝ} (bnd : |x k| ≤ b) :
        |u s k| ≤ 9/8*b+‖x‖/64 := by
      have ek := (norm_le_pi_norm (u s-slowPath x s) k).trans err
      have tri := norm_le_norm_add_norm_sub (slowPath x s k) (u s k)
      rw [norm_sub_rev] at tri
      simp only [Pi.sub_apply,Real.norm_eq_abs,slowPath,Pi.smul_apply,smul_eq_mul,abs_mul,
        abs_of_pos (Real.exp_pos _)] at tri ek
      linarith only [tri,ek,mul_le_mul (slow_factor_bound hs) bnd (abs_nonneg _) (by norm_num : (0:ℝ) ≤ 9/8)]
    apply field_in_direction_tube (norm_nonneg x) (hx.trans (by norm_num))
    · linarith only [size,err,mul_le_mul_of_nonneg_right (slow_factor_bound hs) (norm_nonneg x),norm_nonneg x]
    · linarith only [coords 0 xu,norm_nonneg x]
    · linarith only [coords 1 xe,norm_nonneg x]
    · linarith only [coords 3 xj,norm_nonneg x]
  exact (compare_linear (by positivity) ode (leq x) (by simp [initial,l0]) residual ht).trans_eq (by ring)

#print axioms slow_shadow
#print axioms directional_center_error
end HopfSpec.TransitionQuarter
