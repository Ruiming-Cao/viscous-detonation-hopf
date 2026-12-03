import Round2sNodes

noncomputable section
namespace HopfSpec.HotAnchor
open Round2sNodes RateEndpoints TransitionNodes

def initialEnergy : ℝ := (burntPoint+center 320) 1
def anchorTicks : ℤ := 20440478060744086052440552493058831713022771
def anchor : ℚ := (anchorTicks:ℚ)/10^48
private def energyTicks : ℤ := 297924497781091987817530959107080726965859221031
private def inverseTicks : ℤ := 4319197361764744691024812726419284729804680462026
private def around (t : ℤ) (r : ℕ) : QInterval :=
  ⟨(((t:ℚ)-r)/10^48,((t:ℚ)+r)/10^48), by
    apply div_le_div_of_nonneg_right _ (by positivity); linarith [Nat.cast_nonneg (α:=ℚ) r]⟩

set_option maxRecDepth 30000
set_option maxHeartbeats 10000000

private theorem initialEnergy_mem : encloses (cell energyTicks 48) initialEnergy := by
  have b := boxAdd_sound temp_mem
    (show encloses (NonemptyInterval.pure (raw 320 1)) (raw 320 1:ℝ) from ⟨le_rfl,le_rfl⟩)
  change encloses (cell energyTicks 48) (zndTemperature 0+(raw 320 1:ℝ))
  exact containedCheck_sound (by decide +kernel) b

theorem ignition_near {e : ℝ} (near : |e-initialEnergy|≤1/10^46) :
    encloses (cell anchorTicks 48) (ignition leftParam e) := by
  have a := initialEnergy_mem
  have adjust := abs_le.mp near
  have ebox : encloses (around energyTicks 101) e := by
    norm_num [encloses,cell,energyTicks,around] at a ⊢
    constructor <;> linarith only [a.1,a.2,adjust.1,adjust.2]
  have hot : ignitionTemp < e := by
    have h := ebox.1
    norm_num [around,energyTicks,ignitionTemp] at h ⊢
    linarith only [h]
  have gap := boxAdd_sound ebox (show encloses (NonemptyInterval.pure (-(83/1250:ℚ)))
      (-(83/1250:ℝ)) from ⟨by norm_num,by norm_num⟩)
  have inv := reciprocalCheck_sound (J:=around inverseTicks 2000) (by decide +kernel) gap
  have arg := boxMul_sound (show encloses (NonemptyInterval.pure (-(5/2:ℚ)))
      (-(5/2:ℝ)) from ⟨by norm_num,by norm_num⟩) inv
  have ex := expCheck_sound (J:=cell anchorTicks 48) (m:=16) (n:=39) (by decide +kernel) arg
  rw [ignition,if_pos hot]
  simpa only [leftParam,ignitionTemp,sub_eq_add_neg,div_eq_mul_inv] using ex

theorem ignition_anchor {e : ℝ} (near : |e-initialEnergy|≤1/10^46) :
    |ignition leftParam e-(anchor:ℝ)| ≤ 1/10^48 := by
  have h := ignition_near near
  norm_num [encloses,cell,anchor,anchorTicks] at h ⊢
  exact abs_le.mpr ⟨by linarith only [h.1],by linarith only [h.2]⟩

theorem actual_anchor : |ignition leftParam ((burntPoint+center 320) 1)-(anchor:ℝ)|≤1/10^48 :=
  ignition_anchor (by simp [initialEnergy])

#print axioms ignition_near
#print axioms actual_anchor
end HopfSpec.HotAnchor
