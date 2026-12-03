import Round2lResult

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch
open private selectArcs from Round2jPrefix

/-- The maximum of the 677 node displacements in their own units. -/
def weightedSize (d : NodeArray) : ℝ := ‖fun i => (nodeWeight i : ℝ)⁻¹ • d i‖

theorem node_le_weightedSize (d : NodeArray) (i : Fin 677) :
    ‖d i‖ ≤ weightedSize d * (nodeWeight i : ℝ) := by
  have hw : 0 < (nodeWeight i : ℝ) := Rat.cast_pos.mpr (nodeWeight_pos i)
  apply (div_le_iff₀ hw).mp
  simpa only [weightedSize,norm_smul,Real.norm_eq_abs,abs_inv,abs_of_pos hw,
    div_eq_inv_mul] using norm_le_pi_norm (fun j => (nodeWeight j : ℝ)⁻¹ • d j) i

private theorem trial_smul (n : ℕ) (s : ℝ) (v : NodeArray) :
    partialTrial n (s • v) = s • partialTrial n v := by
  have h₁ : FrozenMatching.trialAction (s • v) = s • FrozenMatching.trialAction v := by
    funext i
    simp only [FrozenMatching.trialAction,Pi.smul_apply,Matrix.mulVec_smul,smul_sub]
  have h₂ : TransitionMatching.trialAction (s • v) = s • TransitionMatching.trialAction v := by
    funext i
    simp only [TransitionMatching.trialAction,Pi.smul_apply,Matrix.mulVec_smul,smul_sub]
  have h₃ : QuadraticMatching.trialAction (s • v) = s • QuadraticMatching.trialAction v := by
    funext i
    simp only [QuadraticMatching.trialAction,Pi.smul_apply,Matrix.mulVec_smul,smul_sub]
  have h₄ : trial (s • v) = s • trial v := by
    funext i
    simp only [trial,Pi.smul_apply,Matrix.mulVec_smul,smul_sub]
  simp only [partialTrial,QuadraticMatching.prefixTrial,TransitionMatching.prefixTrial,
    h₁,h₂,h₃,h₄,map_smul,smul_add]

/-- A simultaneous finite-difference estimate in the weighted maximum norm. -/
theorem weighted_secant {n : ℕ} (hd : ∀ i, activeArc n i → derivativeAt i)
    {x y : NodeArray} (hx : oldBoxes x ∧ tailBoxes x) (hy : oldBoxes y ∧ tailBoxes y) :
    ‖fun q => (partialJumps n y q - partialJumps n x q - partialTrial n (y-x) q) /
      (rowWeight q : ℝ)‖ ≤ (103422/10^6) * weightedSize (y-x) := by
  let d := y-x
  let s := weightedSize d
  have hs : 0 ≤ s := norm_nonneg _
  let v := s⁻¹ • d
  have eqn : s • v = d := by
    rcases hs.eq_or_lt with h|h
    · have hz : d = 0 := by
        funext i
        apply norm_le_zero_iff.mp
        simpa only [← show s = weightedSize d from rfl,← h,zero_mul] using node_le_weightedSize d i
      simp [v,hz]
    · simp [v,smul_smul,h.ne']
  have hu : unitDirections v := by
    intro i
    rw [show v i = s⁻¹ • d i from rfl,norm_smul,Real.norm_eq_abs,abs_inv,abs_of_nonneg hs]
    rcases hs.eq_or_lt with h|h
    · simp only [← h,inv_zero,zero_mul]
      exact ((Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos i)).le
    · rw [← div_eq_inv_mul]
      exact (div_le_iff₀ h).mpr (by simpa only [mul_comm] using node_le_weightedSize d i)
  have he : x+s • v = y := by rw [eqn]; dsimp [d]; abel
  have pos : 0 ≤ (103422/10^6 : ℝ)*s := mul_nonneg (by norm_num) hs
  apply (pi_norm_le_iff_of_nonneg pos).mpr
  intro q
  have b := partial_secant hd x v hu hs hx (he.symm ▸ hy) q
  rw [he] at b
  have ht : s * partialTrial n v q = partialTrial n (y-x) q :=
    (congrFun (trial_smul n s v) q).symm.trans (congrArg (fun z => partialTrial n z q) eqn)
  rw [ht] at b
  simpa only [Real.norm_eq_abs,abs_div,abs_of_pos ((Rat.cast_pos (K:=ℝ)).mpr (rowWeight_pos q)),
    mul_comm (103422/10^6 : ℝ)] using b

#print axioms weighted_secant
end HopfSpec.MixedReport
