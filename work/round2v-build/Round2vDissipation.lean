import Round2vVariation

noncomputable section
open Set Metric
open scoped Topology
namespace HopfSpec.VolumeFlow

/-- A shifted derivative estimate propagates a forcing error at unit gain. -/
theorem shifted_error_bound {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {d d' : ℝ → E} {a b K ε δ : ℝ}
    (hd : ∀ t∈Icc a b, HasDerivWithinAt d (d' t) (Icc a b) t)
    (start : ‖d a‖≤δ)
    (ineq : ∀ t∈Ico a b, ‖d' t+K • d t‖≤K*‖d t‖+ε)
    {t : ℝ} (ht : t∈Icc a b) :
    ‖d t‖≤δ+(t-a)*ε := by
  let g (s : ℝ) := Real.exp (K*s)
  have dg (s : ℝ) : HasDerivAt g (g s*K) s := by
    simpa [g] using ((hasDerivAt_id s).const_mul K).exp
  have gp (s : ℝ) : 0<g s := Real.exp_pos _
  let y (s : ℝ) := g s • d s
  have dy (s : ℝ) (hs : s∈Icc a b) :
      HasDerivWithinAt y (g s • (d' s+K • d s)) (Icc a b) s := by
    simpa only [y,smul_add,smul_smul] using (dg s).hasDerivWithinAt.smul (hd s hs)
  have yn (s : ℝ) : ‖y s‖=g s*‖d s‖ := by
    simp [y,norm_smul,Real.norm_eq_abs,abs_of_pos (gp s)]
  have all_e (r : ℝ) (hr : r∈Ioi ε) : ‖d t‖≤δ+(t-a)*r := by
    let B (s : ℝ) := g s*(δ+(s-a)*r)
    let B' (s : ℝ) := g s*(K*(δ+(s-a)*r)+r)
    have dB (s : ℝ) : HasDerivAt B (B' s) s := by
      convert (dg s).mul ((((hasDerivAt_id s).sub_const a).mul_const r).const_add δ) using 1
      dsimp [B,B']
      ring
    have ini : ‖y a‖≤B a := by simpa [B,yn] using mul_le_mul_of_nonneg_left start (gp a).le
    have fence (s : ℝ) (hs : s∈Ico a b) (edge : ‖y s‖=B s) :
        ‖g s • (d' s+K • d s)‖ < B' s := by
      have eq := mul_left_cancel₀ (gp s).ne' (show g s*‖d s‖=g s*(δ+(s-a)*r) by simpa only [yn,B] using edge)
      rw [norm_smul,Real.norm_eq_abs,abs_of_pos (gp s)]
      apply mul_lt_mul_of_pos_left _ (gp s)
      exact (ineq s hs).trans_lt (by rw [eq]; exact add_lt_add_left hr _)
    have h := image_norm_le_of_norm_deriv_right_lt_deriv_boundary
      (fun s hs => (dy s hs).continuousWithinAt)
      (fun s hs => (dy s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
      ini dB fence ht
    have hh : g t*‖d t‖≤g t*(δ+(t-a)*r) := by simpa only [yn,B] using h
    exact le_of_not_gt (fun bad => (not_lt_of_ge hh) (mul_lt_mul_of_pos_left bad (gp t)))
  change ‖d t‖ ≤ (fun r : ℝ => δ+(t-a)*r) ε
  convert continuousWithinAt_const.closure_le _ _ all_e
  · simp only [closure_Ioi,left_mem_Ici]
  · exact (continuous_const.add (continuous_const.mul continuous_id)).continuousWithinAt

#print axioms shifted_error_bound
end HopfSpec.VolumeFlow
