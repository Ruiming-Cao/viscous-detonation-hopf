import RateVolumeIntegral
import RateEndpoints

noncomputable section
open Set
namespace HopfSpec.RateVolume
open RateEndpoints

theorem scaled_order_bounds :
    -1≤scaledParam 1 ∧ scaledParam 1≤scaledParam (1/2) ∧ scaledParam (1/2)≤1 := by
  have a := tOne_ok
  have b := tHalf_ok
  have lo : (-1:ℚ)≤tOneBox.fst := by decide +kernel
  have mid : tOneBox.snd≤tHalfBox.fst := by decide +kernel
  have hi : tHalfBox.snd≤(1:ℚ) := by decide +kernel
  have rlo := (Rat.cast_le (K:=ℝ)).mpr lo
  have rmid := (Rat.cast_le (K:=ℝ)).mpr mid
  have rhi := (Rat.cast_le (K:=ℝ)).mpr hi
  push_cast at rlo rhi
  exact ⟨rlo.trans a.1,a.2.trans (rmid.trans b.1),b.2.trans rhi⟩

theorem scaled_interval_subset :
    uIcc (scaledParam (1/2)) (scaledParam 1) ⊆ Icc (-1:ℝ) 1 := by
  obtain ⟨lo,order,hi⟩ := scaled_order_bounds
  rw [uIcc_of_ge order]; exact Icc_subset_Icc lo hi

theorem domain_bounds {t : ℝ} (ht : t∈Icc (-1:ℝ) 1) :
    2/5≤Zt t ∧ 19/50≤H t ∧ Real.exp (leftParam/H t)≤1200 := by
  have lo : 1/10≤V t := by unfold V; linarith only [ht.1]
  have hi : V t≤9/50 := by unfold V; linarith only [ht.2]
  have fuel : 2/5≤Zt t := by
    unfold Zt Z
    nlinarith only [sq_nonneg (V t-9/50),hi]
  have gap : 19/50≤H t := by
    unfold H G; norm_num [gammaG,freshEnergy,ignitionTemp]
    nlinarith only [mul_nonneg (sub_nonneg.mpr lo) (sub_nonneg.mpr hi),lo]
  have arg : leftParam/H t≤7 := by
    rw [div_le_iff₀ (by linarith only [gap])]
    unfold leftParam; linarith only [gap]
  have exp7 := (expCheck_sound (I:=NonemptyInterval.pure 7)
    (J:=⟨(0,1200),by decide⟩) (m:=8) (n:=14) (by decide +kernel)
    (x:=(7:ℝ)) ⟨by norm_num,by norm_num⟩).2
  exact ⟨fuel,gap,(Real.exp_le_exp.mpr arg).trans exp7⟩

#print axioms scaled_order_bounds
#print axioms scaled_interval_subset
#print axioms domain_bounds
end HopfSpec.RateVolume
