import QuadraticZeroSection
import HopfSpec.PhaseCrossing

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.QuadraticZeroSection
open TransitionNodes

def archive : ProfilePoint := burntPoint+center 320
def volumeCorrected : ProfilePoint :=
  center 320 + (Pi.single (0 : Fin 4) (-phaseResidual (center 320)) : ProfilePoint)

private theorem radius_lower : (1/10^11:ℝ) ≤ (radius 320:ℝ) := by
  have q : (1/10^11:ℚ) ≤ radius 320 := by decide +kernel
  simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr q

/-- A point on the exact section obtained by changing only the volume. -/
theorem corrected_on_section :
    phaseResidual volumeCorrected=0 ∧ ‖volumeCorrected-center 320‖<4/10^17 ∧
    inBox 320 volumeCorrected ∧ ∀ j : Fin 4, j≠0 → volumeCorrected j=center 320 j := by
  have d : ‖volumeCorrected-center 320‖ = -phaseResidual (center 320) := by
    rw [volumeCorrected,add_sub_cancel_left,Pi.norm_single,Real.norm_eq_abs,
      abs_of_pos (by linarith only [end_center_phase.2])]
  have h : ‖volumeCorrected-center 320‖<4/10^17 := by rw [d]; linarith only [end_center_phase.1]
  refine ⟨?_,h,h.le.trans ((by norm_num : (4/10^17:ℝ) ≤ 1/10^11).trans radius_lower),?_⟩
  · simp only [phaseResidual,volumeCorrected,Pi.add_apply,Pi.single_eq_same]
    ring
  · intro j hj
    simp [volumeCorrected,Pi.single_eq_of_ne hj]

def horizon : ℝ := 2/10^17
private def tubeNN : NNReal := 2/10^16
private def tubeRadius : ℝ := tubeNN

private theorem in_frozen_box {y : ProfilePoint} (hy : y∈closedBall archive tubeRadius) :
    inBox 320 (y-burntPoint) := by
  have eqn : y-burntPoint-center 320=y-archive := by unfold archive; abel
  have h : ‖y-archive‖ ≤ tubeRadius := by simpa only [←dist_eq_norm] using hy
  change ‖y-burntPoint-center 320‖ ≤ _
  rw [eqn]
  exact h.trans ((by norm_num [tubeRadius,tubeNN] : tubeRadius ≤ 1/10^11).trans radius_lower)

private theorem physical_box {y : ProfilePoint} (hy : y∈closedBall archive tubeRadius) : phaseBox y := by
  have b := end_phase_box (in_frozen_box hy)
  rwa [show burntPoint+(y-burntPoint)=y by abel] at b

/-- A solution launched at the archived physical state stays in the frozen
    terminal box and crosses the marker once within the certified time window. -/
theorem exact_short_crossing :
    ∃ u : ℝ → ProfilePoint, u 0=archive ∧ solvesOn (fun _ => profileField leftParam) u 0 horizon ∧
      (∀ t ∈ Icc 0 horizon, inBox 320 (u t-burntPoint) ∧
        3 ≤ profileField leftParam (u t) 0 ∧ profileField leftParam (u t) 0 ≤ 4) ∧
      ∃ s ∈ Ioo 0 horizon, u s 0=marker ∧
        (marker-archive 0)/4 ≤ s ∧ s ≤ (marker-archive 0)/3 ∧
        (∀ t ∈ Icc 0 horizon, u t 0=marker → t=s) := by
  let B := closedBall archive tubeRadius
  have par : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have sm y (hy : y∈B) : ContDiffAt ℝ 3 (profileField leftParam) y := by
    have b := physical_box hy
    apply field_hot_smooth
    · linarith only [b.1.1]
    · unfold ignitionTemp; linarith only [b.2.1.1]
  have cont : ContinuousOn (fderiv ℝ (profileField leftParam)) B := fun y hy =>
    ((sm y hy).fderiv_right (m:=2) (by norm_num)).continuousAt.continuousWithinAt
  obtain ⟨K,hK⟩ := (isCompact_closedBall archive tubeRadius).exists_bound_of_continuousOn cont
  have lp := tubeLipschitz_of_jacobian (fun y (hy : y∈B) =>
    ((sm y hy).differentiableAt (by norm_num)).hasFDerivAt.hasFDerivWithinAt) hK
  let pb : PicardLindelof ProfilePoint := {
    toFun := fun _ => profileField leftParam, tMin := 0, tMax := horizon,
    t₀ := ⟨0,le_rfl,by norm_num [horizon]⟩, x₀ := archive,
    C := 10, R := tubeNN, L := Real.toNNReal K,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,by norm_num [horizon]⟩, hR := by norm_num [tubeNN],
      lipschitz := fun _ _ => lp, cont := fun _ _ => continuousOn_const,
      norm_le := fun _ _ y hy => (phase_box_field par (physical_box hy)).2.2,
      C_mul_le_R := by norm_num [horizon,tubeNN] } }
  obtain ⟨u,initial,sol,tube⟩ := picard_in_ball pb
  change u 0=archive at initial
  change solvesOn (fun _ => profileField leftParam) u 0 horizon at sol
  have ball t (ht : t∈Icc 0 horizon) : u t ∈ B := tube t ht
  have box t (ht : t∈Icc 0 horizon) : phaseBox (u t) := physical_box (ball t ht)
  have left : (0:ℝ)∈Icc 0 horizon := ⟨le_rfl,by norm_num [horizon]⟩
  have right : horizon∈Icc 0 horizon := ⟨left.2,le_rfl⟩
  have gap := marker_secant par sol box left right right.1
  have initneg := end_center_phase
  change -(4/10^17:ℝ)<archive 0-marker ∧ archive 0-marker < -(3/10^17:ℝ) at initneg
  have hl : u 0 0 < marker := by rw [initial]; linarith only [initneg.2]
  have hr : marker < u horizon 0 := by
    rw [initial] at gap
    linarith only [gap.1,initneg.1,show horizon=(2/10^17:ℝ) from rfl]
  have vc : ContinuousOn (fun t => u t 0) (Icc 0 horizon) :=
    fun t ht => ((hasDerivWithinAt_pi.mp (sol t ht)) 0).continuousWithinAt
  obtain ⟨s,hs,eqn⟩ := intermediate_value_Icc right.1 vc
    (show marker∈Icc (u 0 0) (u horizon 0) from ⟨hl.le,hr.le⟩)
  change u s 0=marker at eqn
  have time := marker_secant par sol box left hs hs.1
  rw [eqn,initial] at time
  refine ⟨u,initial,sol,fun t ht => ⟨in_frozen_box (ball t ht),(phase_box_field par (box t ht)).1,
    (phase_box_field par (box t ht)).2.1⟩,s,⟨?_,?_⟩,eqn,by linarith only [time.2],
    by linarith only [time.1],?_⟩
  · linarith only [time.2,initneg.2]
  · linarith only [time.1,initneg.1,show horizon=(2/10^17:ℝ) from rfl]
  · intro t ht hmark
    rcases le_total t s with h|h
    · have g := (marker_secant par sol box ht hs h).1
      rw [hmark,eqn] at g
      linarith only [g,h]
    · have g := (marker_secant par sol box hs ht h).1
      rw [hmark,eqn] at g
      linarith only [g,h]

#print axioms corrected_on_section
#print axioms exact_short_crossing
end HopfSpec.QuadraticZeroSection
