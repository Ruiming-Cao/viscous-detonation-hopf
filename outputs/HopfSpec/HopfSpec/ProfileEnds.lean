import HopfSpec.ProfileFlow
import HopfSpec.BenchmarkBounds
import HopfSpec.Calibration

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec

def freshPoint : ProfilePoint := ![1,freshEnergy,1,0]
def burntPoint : ProfilePoint := ![zndVolume 0,zndTemperature 0,0,0]

def gasMomentum (v e : ℝ) := -(v*(v-1)+gammaG*(e-freshEnergy*v))
def gasEnergy (v e z j : ℝ) :=
  (v-1)^2/2 - (e-freshEnergy) - gammaG*freshEnergy*(v-1) - heat*(z+j-1)

/-- Component formulas for the frozen ODE in the positive-volume chart. -/
theorem profileField_eq_components (a : ℝ) {w : ProfilePoint} (hv : w 0 ≠ 0) :
    profileField a w = ![gasMomentum (w 0) (w 1)/diffusivity,
      w 0 * gasEnergy (w 0) (w 1) (w 2) (w 3)/diffusivity,
      (w 0)^2*w 3/diffusivity,
      rate a*ignition a (w 1)*w 2-(w 0)^2*w 3/diffusivity] := by
  have hint : internal (liftProfilePoint w) = w 1 := by
    change w 1 + (1-w 0)^2/2 - (1-w 0)^2/2 = w 1
    ring
  funext i
  fin_cases i
  · change -(w 0*(pressure (liftProfilePoint w)-gammaG*freshEnergy-(1-w 0))/diffusivity) = _
    rw [pressure,hint]
    change -(w 0*(gammaG*w 1/w 0-gammaG*freshEnergy-(1-w 0))/diffusivity) = gasMomentum _ _/_
    unfold gasMomentum
    field_simp [hv,show diffusivity ≠ 0 by norm_num [diffusivity]]
    ring
  · have h := profileEnergy_preprint_difference a w
    change profileField a w 1 = w 0 * gasEnergy _ _ _ _ / diffusivity
    unfold preprintEnergySlope at h
    unfold gasEnergy
    linear_combination h
  · rfl
  · change rate a*ignition a (internal (liftProfilePoint w))*w 2-_ = _
    rw [hint]
    rfl

theorem freshGas_zeros : gasMomentum 1 freshEnergy = 0 ∧ gasEnergy 1 freshEnergy 1 0 = 0 := by
  simp [gasMomentum,gasEnergy]

theorem burntGas_zeros : gasMomentum (zndVolume 0) (zndTemperature 0) = 0 ∧
    gasEnergy (zndVolume 0) (zndTemperature 0) 0 0 = 0 := by
  have hv : zndVolume 0 ≠ 0 := ne_of_gt (lt_trans (by norm_num) (strongBranch_volume_bounds (z := 0) ⟨le_rfl,zero_le_one⟩).1)
  obtain ⟨_,hm,he⟩ := strongBranch_jump (z := 0) ⟨le_rfl,zero_le_one⟩
  have hp : gammaG*zndTemperature 0/zndVolume 0 = gammaG*freshEnergy+1-zndVolume 0 := by linarith
  rw [hp] at he
  have hp' := (div_eq_iff hv).mp hp
  constructor
  · unfold gasMomentum
    linear_combination -hp'
  · unfold gasEnergy
    linear_combination -he

theorem profile_end_equilibria (a : ℝ) :
    profileField a freshPoint = 0 ∧ profileField a burntPoint = 0 := by
  have hcold : ignition a freshEnergy = 0 := by norm_num [ignition,freshEnergy,ignitionTemp]
  have hv : zndVolume 0 ≠ 0 := ne_of_gt (lt_trans (by norm_num) (strongBranch_volume_bounds (z := 0) ⟨le_rfl,zero_le_one⟩).1)
  constructor
  · rw [profileField_eq_components a (show freshPoint 0 ≠ 0 by norm_num [freshPoint])]
    funext i
    fin_cases i <;> simp [freshPoint,freshGas_zeros.1,freshGas_zeros.2,hcold]
  · rw [profileField_eq_components a (show burntPoint 0 ≠ 0 from hv)]
    funext i
    fin_cases i <;> simp [burntPoint,burntGas_zeros.1,burntGas_zeros.2]

end HopfSpec
