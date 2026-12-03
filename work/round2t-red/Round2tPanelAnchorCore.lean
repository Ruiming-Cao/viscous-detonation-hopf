import Round2tIgnitionAnchor

noncomputable section
namespace HopfSpec.HotAnchor
open RateEndpoints

def fittedAnchor (b e : ℤ) : Prop :=
  |(e:ℝ)/10^70 - ignition leftParam (freshEnergy+(b:ℝ)/10^70)| ≤ 1/10^26

def modelArg (b : ℤ) : ℚ := -(5/2)/((b:ℚ)/10^70-41/10000)
def modelBox (e : ℤ) : QInterval :=
  ⟨((e:ℚ)/10^70-1/10^26,(e:ℚ)/10^70+1/10^26),by linarith⟩

theorem fitted_of_exp {b e arg : ℤ} {m n : ℕ}
    (hot : (41/10000 : ℚ)<(b:ℚ)/10^70)
    (inBox : (cell arg 30).fst ≤ modelArg b ∧ modelArg b ≤ (cell arg 30).snd)
    (check : expCheck (cell arg 30) (modelBox e) m n = true) : fittedAnchor b e := by
  have hx : encloses (cell arg 30) (modelArg b:ℝ) :=
    ⟨(Rat.cast_le (K:=ℝ)).mpr inBox.1,(Rat.cast_le (K:=ℝ)).mpr inBox.2⟩
  have ex := expCheck_sound check hx
  have gap : freshEnergy+(b:ℝ)/10^70-ignitionTemp=(b:ℝ)/10^70-41/10000 := by
    unfold freshEnergy ignitionTemp; ring
  have hg : ignitionTemp < freshEnergy+(b:ℝ)/10^70 := by
    have h := (Rat.cast_lt (K:=ℝ)).mpr hot
    push_cast at h
    linarith only [h,gap]
  have ew : ignition leftParam (freshEnergy+(b:ℝ)/10^70) = Real.exp (modelArg b:ℝ) := by
    rw [ignition,if_pos hg,gap]; norm_num [leftParam,modelArg]
  rw [fittedAnchor,ew]
  have hlo := ex.1
  have hhi := ex.2
  norm_num [modelBox] at hlo hhi
  exact abs_le.mpr ⟨by linarith only [hhi],by linarith only [hlo]⟩

end HopfSpec.HotAnchor
