import QuadraticZeroSection
import HopfSpec.FreshPhysical
import Round2mMatching

noncomputable section
namespace HopfSpec.MixedReport
open TransitionNodes FrozenMatching LeftArc.WeightedBatch Set
open private unitBox in BurntTightInputs.temp

private theorem fresh_box {x : ProfilePoint} (hx : QuadraticZeroSection.inBox 324 x) :
    tailEnergy (freshCoordinates (burntPoint+x)) ≤ (1/2000:ℝ)^2 ∧ 0 ≤ x 3 := by
  have co (j : Fin 4) : |x j - (raw 324 j:ℝ)| ≤ (TransitionNodes.radius 324:ℝ) :=
    (norm_le_pi_norm (x-center 324) j).trans hx
  have table :
      (74397/100000:ℚ) ≤ raw 324 0-TransitionNodes.radius 324 ∧ raw 324 0+TransitionNodes.radius 324 ≤ 74399/100000 ∧
      -(90603/100000:ℚ) ≤ raw 324 1-TransitionNodes.radius 324 ∧ raw 324 1+TransitionNodes.radius 324 ≤ -(90601/100000) ∧
      0 ≤ raw 324 3-TransitionNodes.radius 324 ∧ raw 324 3+TransitionNodes.radius 324 ≤ 1/100000 := by decide +kernel
  obtain ⟨a,b,c,d,e,f⟩ := table
  have bounds {j : Fin 4} {l u : ℚ} (hl : l ≤ raw 324 j-TransitionNodes.radius 324) (hu : raw 324 j+TransitionNodes.radius 324 ≤ u) :
      (l:ℝ) ≤ x j ∧ x j ≤ (u:ℝ) := by
    have lo := (Rat.cast_le (K:=ℝ)).mpr hl
    have hi := (Rat.cast_le (K:=ℝ)).mpr hu
    push_cast at lo hi
    obtain ⟨h₁,h₂⟩ := abs_le.mp (co j)
    constructor <;> linarith
  have U := bounds a b
  have E := bounds c d
  have J := bounds e f
  push_cast at U E J
  have T := BurntTightInputs.temperature_ok
  norm_num [encloses,BurntTightInputs.temp,unitBox] at T
  have h₀ : |zndVolume 0 + x 0 - 1| ≤ 1/10000 := abs_le.mpr (by
    constructor <;> linarith only [U.1,U.2,burntVolume_certified.1,burntVolume_certified.2])
  have h₁ : |zndTemperature 0 + x 1 - freshEnergy| ≤ 1/10000 := abs_le.mpr (by
    unfold freshEnergy; constructor <;> linarith only [T.1,T.2,E.1,E.2])
  have h₂ : |x 3| ≤ 1/10000 := by rw [abs_of_nonneg J.1]; linarith only [J.2]
  have sq {u : ℝ} (h : |u| ≤ 1/10000) : u^2 ≤ (1/10000:ℝ)^2 := by
    simpa using pow_le_pow_left₀ (abs_nonneg u) h 2
  refine ⟨?_,J.1⟩
  change (zndVolume 0+x 0-1)^2+(zndTemperature 0+x 1-freshEnergy)^2+((0:ℝ)+x 3)^2 ≤ _
  rw [zero_add]
  linarith only [sq h₀,sq h₁,sq h₂]

/-- Closing z+j=1 anywhere in the archived endpoint box supplies the admissible physical fresh tail. -/
theorem physical_fresh_endpoint (a : ℝ) {x : ProfilePoint} (hx : QuadraticZeroSection.inBox 324 x)
    (h : x 2+x 3=1) :
    ∃ w : ℝ → ProfilePoint, w 0=burntPoint+x ∧
      (∀ t > 0, rhs a (fun s => liftProfilePoint (w s)) t = 0) ∧ ∀ t ∈ Ici (0:ℝ),
        HasDerivWithinAt w (profileField a (w t)) (Ici 0) t ∧
        admissible (liftProfilePoint (w t)) ∧
        marker < w t 0 ∧
        dist (liftProfilePoint (w t)) fresh ≤
          2*(Real.sqrt (tailEnergy (freshCoordinates (burntPoint+x)))*Real.exp (-10*t)) := by
  let p := burntPoint+x
  obtain ⟨hb,hj⟩ := fresh_box hx
  have plane : p 2+p 3=1 := by change (0+x 2)+(0+x 3)=1; simpa using h
  obtain ⟨b,he⟩ := (chart_range p).mpr plane
  have eqn : freshChart (freshCoordinates p)=p := by rw [←he,freshCoordinates_leftInverse]
  have j : 0 ≤ freshCoordinates p 2 := by change 0 ≤ 0+x 3; simpa using hj
  obtain ⟨w,h₀,hw⟩ := fresh_physical_tail a hb j
  refine ⟨w,h₀.trans eqn,hw.1,fun t ht => ?_⟩
  obtain ⟨ode,adm,decay⟩ := hw.2 t ht
  refine ⟨ode,adm,?_,decay⟩
  have small : Real.sqrt (tailEnergy (freshCoordinates p)) ≤ 1/2000 :=
    (Real.sqrt_le_left (by norm_num)).mpr hb
  have factor : Real.exp (-10*t) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith only [show 0 ≤ t from ht])
  rw [dist_eq_norm] at decay
  have d := (norm_le_pi_norm (liftProfilePoint (w t)-fresh) 0).trans decay
  change |w t 0-1| ≤ 2*(Real.sqrt (tailEnergy (freshCoordinates p))*Real.exp (-10*t)) at d
  have bd := mul_le_mul small factor (Real.exp_pos _).le (by norm_num)
  change (zndVolume 0+1)/2 < w t 0
  linarith only [(abs_le.mp d).1,bd,burntVolume_certified.2]

#print axioms physical_fresh_endpoint

theorem last_node_in_box {z : RowArray} (hz : z ∈ Metric.closedBall 0 1) :
    QuadraticZeroSection.inBox 324 (nodes z 676) := by
  have b : ‖z‖ ≤ 1 := by simpa only [Metric.mem_closedBall,dist_zero_right] using hz
  have cen : TransitionMatching.archivedCenters 676 = center 324 := TransitionMatching.archived_new 324
  change ‖nodes z 676 - center 324‖ ≤ (nodeWeight 676 : ℝ)
  rw [←cen]
  have h : 0 ≤ (nodeWeight 676 : ℝ) := ((Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos 676)).le
  simp only [nodes,Pi.add_apply,add_sub_cancel_left]
  apply (pi_norm_le_iff_of_nonneg h).mpr
  intro j
  simp only [displacement,norm_mul,Real.norm_eq_abs,abs_of_nonneg h]
  exact (mul_le_mul_of_nonneg_left ((norm_le_pi_norm z (nodeRow 676 j)).trans b) h).trans_eq (mul_one _)

#print axioms last_node_in_box
end HopfSpec.MixedReport
