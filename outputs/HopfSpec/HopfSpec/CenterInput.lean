import HopfSpec.FastSection

noncomputable section
open Set Metric
namespace HopfSpec

private theorem baseIn : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩

/-- The sign and magnitude of the slow contribution to the entrance fast projection. -/
theorem fast_slow_coefficient {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    -(12/10^8) ≤ fastPlus b ∧ fastPlus b ≤ 0 := by
  let V := zndVolume 0
  have v : 25601/100000 ≤ V ∧ V ≤ 25603/100000 := burntVolume_certified
  have m := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M 2 3) hm
  have h := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M 1 2) hm
  change b.m=V^2/diffusivity at m
  change b.H= -V*heat/diffusivity at h
  norm_num [diffusivity,heat] at m h
  have mh : b.m ≤ 132/100 := by
    nlinarith only [m,mul_nonneg (show 0 ≤ 2561/10000-V by linarith only [v.2])
      (show 0 ≤ 2561/10000+V by linarith only [v.1])]
  have H : -(33/10) ≤ b.H ∧ b.H ≤ 0 := by constructor <;> linarith only [h,v.1,v.2]
  have eq : (3-b.rp)*(3-b.rn)=9+3*b.m-b.m*b.k := by
    linear_combination -3*b.chem_sum+b.chem_prod
  have rp : b.rp ≤ 3 := by
    by_contra! hn
    nlinarith only [eq,mul_le_mul_of_nonneg_left (base_fast_rate_entry hm) b.m_pos.le,mh,
      mul_nonpos_of_nonpos_of_nonneg (show 3-b.rp ≤ 0 by linarith only [hn])
        (show 0 ≤ 3-b.rn by linarith only [b.rn_neg])]
  have gp := fast_rate_lower hm
  have gn := (base_mode_separation hm).2.2.1
  have d1 : 0 < b.gp-b.gn := sub_pos.mpr (b.gn_neg.trans b.gp_pos)
  have d2 : 0 < b.gp-b.rp := by linarith only [rp,gp]
  have h1 : -(211/1000) ≤ b.H/(b.gp-b.gn) := (le_div_iff₀ d1).mpr (by linarith only [gp,gn,H.1])
  have hu : b.H/(b.gp-b.gn) ≤ 0 := div_nonpos_of_nonpos_of_nonneg H.2 d1.le
  have gain := mul_le_mul_of_nonneg_right h1 (add_pos b.m_pos b.rp_pos).le
  have lo : -(912/1000) ≤ (b.H/(b.gp-b.gn))*(b.m+b.rp) := by linarith only [mh,rp,gain]
  unfold fastPlus fuelGasGain
  rw [mul_assoc]
  exact ⟨(le_div_iff₀ d2).mpr (by unfold burntScale; linarith only [lo,gp,rp]),
    div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos burntScale_pos.le
      (mul_nonpos_of_nonpos_of_nonneg hu (add_pos b.m_pos b.rp_pos).le)) d2.le⟩

/-- Initial value for a four-unit propagation in the weighted physical norm. -/
theorem weighted_cutoff_size (d : FirstJoinData) (cert : UpstreamControl d) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) : ‖tangentWeight (d.left 0 p-burntPoint)‖ ≤ 4/10^30 := by
  let b := d.modes
  let X := d.tail 0 p
  have bd := burnt_block_bounds baseIn d.graph.1
  have cen := mem_closedBall.mp hp
  rw [dist_eq_norm] at cen
  have pr := (norm_le_pi_norm (p-blockCenter) 0).trans cen
  change |p 0-225503/10^39| ≤ 1/10^33 at pr
  have p0 : |p 0| ≤ 2/10^33 := abs_le.mpr (by constructor <;> linarith only [(abs_le.mp pr).1,(abs_le.mp pr).2])
  have p1 := (fast_input_size d.graph.1 hp).2
  have small := mem_ball_zero_iff.mp (block_subset hp)
  have coord := (d.graph.2 p (by unfold blockSize at small; unfold burntRadius; linarith only [small])).2
  have cut i := (norm_le_pi_norm (X-linearTail b 0 p) i).trans (cert p hp).1
  have a := cut 1
  have n := cut 3
  rw [linearTail_initial] at a n
  change |X 1-stableGasSlope b*p 1| ≤ _ at a
  change |X 3-0| ≤ _ at n
  rw [sub_zero] at n
  have X0 : |X 0| ≤ 2/10^33 := by simpa only [X,coord.1] using p0
  have X2 : |X 2| ≤ 8/10^27 := by simpa only [X,coord.2] using p1
  have st : |stableGasSlope b*p 1| ≤ (4/10^7)*(8/10^27) := by
    rw [abs_mul]; exact mul_le_mul (fast_coefficients d.graph.1).2.2 p1 (abs_nonneg _) (by norm_num)
  have X1 : |X 1| ≤ 4/10^33 := by
    have tr := abs_add_le (X 1-stableGasSlope b*p 1) (stableGasSlope b*p 1)
    rw [sub_add_cancel] at tr
    linarith only [a,st,tr]
  obtain ⟨gp,gu,_,rp,rn⟩ := base_mode_separation d.graph.1
  have ag : |b.gp-b.A| ≤ 4 := abs_le.mpr (by constructor <;> linarith only [gp,gu,bd.aBounds.1,bd.aBounds.2])
  have an : |b.gn-b.A| ≤ 41 := abs_le.mpr (by constructor <;> linarith only [bd.gasMinus.1,bd.gasMinus.2,bd.aBounds.1,bd.aBounds.2])
  have ar : |b.rn| ≤ 6 := abs_le.mpr ⟨by linarith only [rn],by linarith only [b.rn_neg]⟩
  rw [d.start p hp,add_sub_cancel_left]
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 4/10^30)).mpr
  intro i
  fin_cases i
  · change |1*(b.B*(X 0+X 1))| ≤ _
    rw [one_mul,abs_mul,bd.bEq]
    have tr := (abs_add_le _ _).trans (add_le_add X0 X1)
    norm_num; linarith only [tr]
  · change |4*((b.gp-b.A)*X 0+(b.gn-b.A)*X 1)| ≤ _
    rw [abs_mul]
    have tr := abs_add_le ((b.gp-b.A)*X 0) ((b.gn-b.A)*X 1)
    rw [abs_mul,abs_mul] at tr
    have lo := add_le_add (mul_le_mul ag X0 (abs_nonneg _) (by norm_num)) (mul_le_mul an X1 (abs_nonneg _) (by norm_num))
    norm_num; linarith only [tr,lo]
  · change |100*(burntScale*b.m*(X 2+X 3))| ≤ _
    rw [abs_mul,abs_mul,abs_mul,abs_of_pos burntScale_pos,abs_of_pos b.m_pos]
    have tr := (abs_add_le _ _).trans (add_le_add X2 n)
    have er := mul_le_mul (mul_le_mul_of_nonneg_left bd.mBounds.2 burntScale_pos.le) tr (abs_nonneg _) (by norm_num [burntScale])
    norm_num [burntScale] at er ⊢
    linarith only [er]
  · change |100*(burntScale*(b.rp*X 2+b.rn*X 3))| ≤ _
    rw [abs_mul,abs_mul,abs_of_pos burntScale_pos]
    have tr := abs_add_le (b.rp*X 2) (b.rn*X 3)
    rw [abs_mul,abs_mul,abs_of_pos b.rp_pos] at tr
    have lo := add_le_add (mul_le_mul rp X2 (abs_nonneg _) (by norm_num)) (mul_le_mul ar n (abs_nonneg _) (by norm_num))
    norm_num [burntScale]; linarith only [tr,lo]

end HopfSpec
