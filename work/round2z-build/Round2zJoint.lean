import HopfSpec.IgnitionPassage
import HopfSpec.RateSmooth

noncomputable section
open Set Filter
open scoped Topology ContDiff
namespace HopfSpec

theorem ignition_rescale {a : ℝ} (ha : 0<a) (T : ℝ) :
    ignition a T=expNegInvGlue ((T-ignitionTemp)/a) := by
  by_cases h : ignitionTemp<T
  · rw [ignition,if_pos h,expNegInvGlue,if_neg (not_le.mpr (div_pos (sub_pos.mpr h) ha))]
    congr 1
    rw [inv_div,neg_div]
  · rw [ignition,if_neg h,expNegInvGlue,if_pos (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (not_lt.mp h)) ha.le)]

theorem ignition_joint_smooth {a T : ℝ} (ha : 0<a) :
    ContDiffAt ℝ ∞ (fun q : ℝ × ℝ => ignition q.1 q.2) (a,T) := by
  have e : (fun q : ℝ × ℝ => ignition q.1 q.2) =ᶠ[𝓝 (a,T)]
      (fun q => expNegInvGlue ((q.2-ignitionTemp)/q.1)) := by
    filter_upwards [continuous_fst.continuousAt (Ioi_mem_nhds ha)] with q hq
    exact ignition_rescale hq _
  apply ContDiffAt.congr_of_eventuallyEq _ e
  exact expNegInvGlue.contDiff.contDiffAt.comp _ ((contDiffAt_snd.sub contDiffAt_const).div
    contDiffAt_fst ha.ne')

theorem profileField_joint_smooth {a : ℝ} {x : ProfilePoint} (ha : 0<a) (hv : 0<x 0) :
    ContDiffAt ℝ ∞ (fun q : ℝ × ProfilePoint => profileField q.1 q.2) (a,x) := by
  let f (q : ℝ × ProfilePoint) : ProfilePoint := ![gasMomentum (q.2 0) (q.2 1)/diffusivity,
    q.2 0*gasEnergy (q.2 0) (q.2 1) (q.2 2) (q.2 3)/diffusivity,(q.2 0)^2*q.2 3/diffusivity,
    rate q.1*ignition q.1 (q.2 1)*q.2 2-(q.2 0)^2*q.2 3/diffusivity]
  have X (i : Fin 4) : ContDiffAt ℝ ∞ (fun q : ℝ × ProfilePoint => q.2 i) (a,x) :=
    (contDiff_apply ℝ ℝ i).contDiffAt.comp _ contDiffAt_snd
  have C (r : ℝ) : ContDiffAt ℝ ∞ (fun _ : ℝ × ProfilePoint => r) (a,x) := contDiffAt_const
  have eqn : (fun q : ℝ × ProfilePoint => profileField q.1 q.2) =ᶠ[𝓝 (a,x)] f := by
    filter_upwards [(X 0).continuousAt (Ioi_mem_nhds hv)] with z hz
    exact profileField_eq_components z.1 (show 0<z.2 0 from hz).ne'
  apply ContDiffAt.congr_of_eventuallyEq _ eqn
  apply contDiffAt_pi.mpr
  have v := (X 0).sub (C 1)
  have m := (((X 0).mul v).add ((C gammaG).mul ((X 1).sub ((C freshEnergy).mul (X 0))))).neg
  have e := ((((v.pow 2).div_const 2).sub ((X 1).sub (C freshEnergy))).sub
    ((C (gammaG*freshEnergy)).mul v)).sub ((C heat).mul (((X 2).add (X 3)).sub (C 1)))
  have j := (((X 0).pow 2).mul (X 3)).div_const diffusivity
  intro i
  fin_cases i
  · exact m.div_const diffusivity
  · exact ((X 0).mul e).div_const diffusivity
  · exact j
  · exact (((rate_smooth.contDiffAt.comp _ contDiffAt_fst).mul
      ((ignition_joint_smooth (T:=x 1) ha).comp (a,x) (contDiffAt_fst.prodMk (X 1)))).mul (X 2)).sub j

#print axioms ignition_joint_smooth
#print axioms profileField_joint_smooth
end HopfSpec
