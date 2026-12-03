import HopfSpec.BurntSpectralBounds

noncomputable section
namespace HopfSpec

/-- Fixed scale for the last two columns of the previously defined chart. -/
def burntScale : ℝ := 1/1000000
theorem burntScale_pos : 0 < burntScale := by norm_num [burntScale]

private theorem pair_bound {a b A B : ℝ} (ha : |a| ≤ A) (hb : |b| ≤ B)
    (x : ProfilePoint) (i j : Fin 4) : |a*x i+b*x j| ≤ (A+B)*‖x‖ := by
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul,abs_mul,add_mul]
  exact add_le_add (mul_le_mul ha (norm_le_pi_norm x i) (abs_nonneg _) ((abs_nonneg _).trans ha))
    (mul_le_mul hb (norm_le_pi_norm x j) (abs_nonneg _) ((abs_nonneg _).trans hb))

theorem burnt_chart_constants {b : SaddleBlocks} (h : BurntBlockBounds b) :
    1/2000 ≤ b.decay ∧ b.mixingBound ≤ 100 ∧
    ‖(b.chart burntScale_pos.ne').toContinuousLinearMap‖ ≤ 100 ∧
    ‖(b.chart burntScale_pos.ne').symm.toContinuousLinearMap‖ ≤ 50000000 := by
  have gp := h.gasPlus
  have gn := h.gasMinus
  have rp := h.fuelPlus
  have rn := h.fuelMinus
  have m := h.mBounds
  have A := h.aBounds
  have ng : 2 ≤ b.gp-b.gn := by linarith
  have nr : 1 ≤ b.rp-b.rn := by linarith
  have g0 : 0 < b.gp-b.gn := by linarith
  have r0 : 0 < b.rp-b.rn := by linarith
  have aa : |b.gp-b.A| ≤ 41 := by rw [abs_le]; constructor <;> linarith
  have an : |b.gn-b.A| ≤ 41 := by rw [abs_le]; constructor <;> linarith
  have mm : |b.m| ≤ 2 := by rw [abs_of_pos b.m_pos]; exact m.2
  have pp : |b.rp| ≤ 20 := by rw [abs_of_pos b.rp_pos]; exact rp.2
  have nn : |b.rn| ≤ 25 := by rw [abs_of_neg b.rn_neg]; linarith
  have bb : |b.B| ≤ 4 := by rw [h.bEq]; norm_num
  have eta : 1/1000 ≤ min (min b.gp (-b.gn)) (min b.rp (-b.rn)) := by
    apply le_min <;> apply le_min <;> linarith
  refine ⟨by dsimp only [SaddleBlocks.decay]; linarith only [eta],?_,?_,?_⟩
  · have h1 : |b.H/(b.gp-b.gn)| ≤ 2 := by
      rw [abs_div,abs_of_pos g0,div_le_iff₀ g0]; linarith only [ng,h.hBound]
    have h2 : |b.m+b.rp|+|b.m+b.rn| ≤ 50 := by
      have := abs_add_le b.m b.rp
      have := abs_add_le b.m b.rn
      linarith
    exact (mul_le_mul h1 h2 (by positivity) (by norm_num)).trans_eq (by norm_num)
  · apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
    intro x
    have nx := norm_nonneg x
    apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
    intro i
    change |b.fromModes burntScale x i| ≤ _
    fin_cases i
    · change |b.B*(x 0+x 1)| ≤ _
      rw [mul_add]; exact (pair_bound bb bb x 0 1).trans (by linarith)
    · exact (pair_bound aa an x 0 1).trans (by linarith)
    · change |(burntScale*b.m)*(x 2+x 3)| ≤ _
      rw [mul_add]
      have hm : |burntScale*b.m| ≤ 2 := by rw [abs_mul,abs_of_pos burntScale_pos]; dsimp [burntScale]; linarith
      exact (pair_bound hm hm x 2 3).trans (by linarith)
    · change |burntScale*(b.rp*x 2+b.rn*x 3)| ≤ _
      rw [abs_mul,abs_of_pos burntScale_pos]
      have h' := pair_bound pp nn x 2 3
      dsimp only [burntScale]; linarith
  · apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
    intro x
    have nx := norm_nonneg x
    have dg : 1 ≤ |b.B*(b.gp-b.gn)| := by rw [abs_mul,h.bEq,abs_of_pos g0]; norm_num; linarith
    have dr : burntScale ≤ |burntScale*b.m*(b.rp-b.rn)| := by
      rw [abs_of_pos (mul_pos (mul_pos burntScale_pos b.m_pos) r0)]
      have h' := mul_le_mul m.1 nr (by norm_num) b.m_pos.le
      dsimp only [burntScale]; nlinarith only [h']
    have gas {w : ℝ} (hn : |w| ≤ 45*‖x‖) : |w/(b.B*(b.gp-b.gn))| ≤ 50000000*‖x‖ := by
      rw [abs_div,div_le_iff₀ (by linarith only [dg])]
      nlinarith only [hn,nx,mul_le_mul_of_nonneg_left dg nx]
    have fuel {w : ℝ} (hn : |w| ≤ 27*‖x‖) : |w/(burntScale*b.m*(b.rp-b.rn))| ≤ 50000000*‖x‖ := by
      rw [abs_div,div_le_iff₀ (burntScale_pos.trans_le dr)]
      have h' := mul_le_mul_of_nonneg_left dr nx
      dsimp only [burntScale] at h' ⊢; nlinarith only [hn,nx,h']
    apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
    intro i
    change |b.toModes burntScale x i| ≤ _
    fin_cases i
    · apply gas
      simpa only [neg_mul,←sub_eq_add_neg,show (4:ℝ)+41=45 by norm_num] using pair_bound bb ((abs_neg _).trans_le an) x 1 0
    · apply gas
      simpa only [neg_mul,←sub_eq_add_neg,show (41:ℝ)+4=45 by norm_num] using pair_bound aa ((abs_neg _).trans_le bb) x 0 1
    · apply fuel
      simpa only [neg_mul,←sub_eq_add_neg,show (2:ℝ)+25=27 by norm_num] using pair_bound mm ((abs_neg _).trans_le nn) x 3 2
    · apply fuel
      have h' := pair_bound pp ((abs_neg _).trans_le mm) x 2 3
      simp only [neg_mul,←sub_eq_add_neg] at h'
      linarith only [h',nx]

end HopfSpec
