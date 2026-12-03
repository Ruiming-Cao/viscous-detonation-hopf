import Round2zPhysical
import HopfSpec.UnitVariation

noncomputable section
open Filter Set Metric Asymptotics
open scoped Topology NNReal ContDiff
namespace HopfSpec.ParamFlow
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

abbrev Quarter := Icc (0:ℝ) (1/4)

/-- A three-point remainder, with the derivative frozen at an independent point. -/
theorem mixed_remainder {G : E → E} {H : ℝ≥0} (df : Differentiable ℝ G)
    (jac : LipschitzWith H (fderiv ℝ G)) (u v c : E) :
    ‖G u - G v - fderiv ℝ G c (u-v)‖ ≤
      H * max ‖u-c‖ ‖v-c‖ * ‖u-v‖ := by
  let R := max ‖u-c‖ ‖v-c‖
  apply (convex_closedBall c R).norm_image_sub_le_of_norm_hasFDerivWithin_le'
    (fun z _ => (df z).hasFDerivAt.hasFDerivWithinAt)
  · intro z hz
    rw [←dist_eq_norm]
    exact (jac.dist_le_mul z c).trans (mul_le_mul_of_nonneg_left hz H.coe_nonneg)
  · simpa only [mem_closedBall,dist_eq_norm] using (le_max_right ‖u-c‖ ‖v-c‖)
  · simpa only [mem_closedBall,dist_eq_norm] using (le_max_left ‖u-c‖ ‖v-c‖)

private theorem defect {z dz : ℝ → E} {K ε : ℝ} (hK : 1 ≤ K) (he : 0 ≤ ε) (ini : z 0=0)
    (hd : ∀ t∈Quarter, HasDerivWithinAt z (dz t) Quarter t)
    (bd : ∀ t∈Quarter, ‖dz t‖≤K*‖z t‖+ε) {t : ℝ} (ht : t∈Quarter) :
    ‖z t‖ ≤ Real.exp K * ε := by
  have hk : 0<K := by linarith
  have h := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (show ‖z 0‖≤0 by simp [ini]) (fun s hs => bd s (Ico_subset_Icc_self hs)) t ht
  rw [sub_zero,gronwallBound_of_K_ne_0 hk.ne'] at h
  have e := Real.exp_le_exp.mpr (mul_le_of_le_one_right hk.le (show t≤1 by linarith only [ht.2]))
  have b := mul_le_mul_of_nonneg_left (show Real.exp (K*t)-1 ≤ Real.exp K by linarith only [e])
    (div_nonneg he hk.le)
  have c' := mul_le_mul_of_nonneg_right (div_le_self he hK) (Real.exp_pos K).le
  nlinarith only [h,b,c']

/-- A nearby pair may vary both arguments. The tangent is integrated along the
base trajectory alone. The estimate proves strict, ambient differentiability. -/
theorem strict_time_of_tangent {G : E → E} {U : ℝ → E → E} {x : E}
    {V : ℝ → E →L[ℝ] E} {K C : ℝ} {H : ℝ≥0} (hK : 1≤K) (hC : 0≤C)
    (df : Differentiable ℝ G) (jac : LipschitzWith H (fderiv ℝ G))
    (ub : ∀ t∈Quarter, ‖fderiv ℝ G (U t x)‖≤K)
    (init : ∀ y, U 0 y=y) (sol : ∀ y, solvesOn (fun _ => G) (fun t => U t y) 0 (1/4))
    (pair : ∀ t∈Quarter, ∀ y z, ‖U t y-U t z‖≤C*‖y-z‖)
    (v0 : V 0=ContinuousLinearMap.id ℝ E)
    (jet : ∀ h, solvesOn (fun t z => fderiv ℝ G (U t x) z) (fun t => V t h) 0 (1/4))
    (t : ℝ) (ht : t∈Quarter) : HasStrictFDerivAt (U t) (V t) x := by
  let M := Real.exp K*(H*C^2)
  have bound (y z : E) : ‖U t y-U t z - V t (y-z)‖ ≤ M*max ‖y-x‖ ‖z-x‖*‖y-z‖ := by
    let v (s : ℝ) := U s y-U s z - V s (y-z)
    let d (s : ℝ) := G (U s y)-G (U s z)-fderiv ℝ G (U s x) (V s (y-z))
    let e := H*(C*max ‖y-x‖ ‖z-x‖)*(C*‖y-z‖)
    have em : 0≤max ‖y-x‖ ‖z-x‖ := (norm_nonneg _).trans (le_max_left ..)
    have de (s : ℝ) (hs : s∈Quarter) := ((sol y s hs).sub (sol z s hs)).sub (jet (y-z) s hs)
    have est (s : ℝ) (hs : s∈Quarter) : ‖d s‖≤K*‖v s‖+e := by
      let A := fderiv ℝ G (U s x)
      have mix := mixed_remainder df jac (U s y) (U s z) (U s x)
      have m : max ‖U s y-U s x‖ ‖U s z-U s x‖ ≤ C * max ‖y-x‖ ‖z-x‖ :=
        max_le ((pair s hs y x).trans (mul_le_mul_of_nonneg_left (le_max_left ..) hC))
          ((pair s hs z x).trans (mul_le_mul_of_nonneg_left (le_max_right ..) hC))
      have r := mul_le_mul (mul_le_mul_of_nonneg_left m H.coe_nonneg) (pair s hs y z)
        (norm_nonneg _) (mul_nonneg H.coe_nonneg (mul_nonneg hC em))
      have iden : d s=A (v s)+(G (U s y)-G (U s z)-A (U s y-U s z)) := by
        dsimp only [d,v,A]; simp only [map_sub]; abel
      rw [iden]
      exact (norm_add_le ..).trans (add_le_add ((A.le_opNorm _).trans
        (mul_le_mul_of_nonneg_right (ub s hs) (norm_nonneg _))) (mix.trans r))
    have vz : v 0=0 := by simp [v,init,v0]
    have q := defect (z:=v) (dz:=d) hK (show 0≤e by dsimp [e]; positivity) vz de est ht
    exact q.trans_eq (by dsimp only [M,e]; ring)
  rw [hasStrictFDerivAt_iff_isLittleO,isLittleO_iff]
  intro ε he
  have ct : Continuous (fun p : E×E => M*max ‖p.1-x‖ ‖p.2-x‖) := by fun_prop
  have small : ∀ᶠ p : E×E in 𝓝 (x,x), M*max ‖p.1-x‖ ‖p.2-x‖ < ε :=
    ct.continuousAt (Iio_mem_nhds (by simpa using he))
  filter_upwards [small] with p hp
  exact (bound p.1 p.2).trans (mul_le_mul_of_nonneg_right hp.le (norm_nonneg _))

def augmented (p : ℝ × ProfilePoint) : ℝ × ProfilePoint := (0,profileField p.1 p.2)

theorem augmented_smooth {a : ℝ} {x : ProfilePoint} (ha : 0<a) (hv : 0<x 0) :
    ContDiffAt ℝ ∞ augmented (a,x) := contDiffAt_const.prodMk (profileField_joint_smooth ha hv)

#print axioms mixed_remainder
#print axioms strict_time_of_tangent
#print axioms augmented_smooth
end HopfSpec.ParamFlow
