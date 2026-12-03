import LeftSection

noncomputable section
open Metric Set
namespace HopfSpec.LeftFrame

/-- Radii in the original fast and slow modal labels at the archived section. -/
def enlargedLabels (b : SaddleBlocks) : Set CutoffPoint :=
  {p | |p 0-free b archive 0|≤1/10^31 ∧ |p 1-free b archive 1|≤1/10^29}

theorem enlarged_labels_fit {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {p : CutoffPoint} (hp : p∈enlargedLabels b) : p∈U ∧ |p 0|≤1/10^29 := by
  have archiveSize : ‖archive‖≤9/10^30 := by
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤9/10^30)).2
    intro i
    have bound := Rat.cast_le (K:=ℝ) |>.mpr (cut_data.2.2 i)
    push_cast at bound
    exact bound
  obtain ⟨fast,slow⟩ := free_bounds hm archive
  unfold burntScale at slow
  have row (i : Fin 2) : |p i|≤|p i-free b archive i|+|free b archive i| := by
    simpa using abs_add_le (p i-free b archive i) (free b archive i)
  have fastSize : |p 0|≤1/10^29 := by linarith only [row 0,hp.1,fast,archiveSize]
  have slowSize : |p 1|≤19/10^24 := by linarith only [row 1,hp.2,slow,archiveSize]
  refine ⟨mem_ball_zero_iff.mpr (lt_of_le_of_lt ?_ (by norm_num [radius] : (19/10^24:ℝ)<radius)),fastSize⟩
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤19/10^24)).2
  intro i
  fin_cases i
  · exact fastSize.trans (by norm_num)
  · exact slowSize

/-- For the same frame already used at −168 every label has an actual
trapped left trajectory, and the original two-column estimate applies. -/
theorem enlarged_left_realization {b X} (fr : Frame b X) {p : CutoffPoint}
    (hp : p∈enlargedLabels b) :
    (∃ W : ℝ → ProfilePoint, W (-168)=burntPoint+trace b X p ∧
      ∀ t≤-168, HasDerivWithinAt W (profileField leftParam (W t)) (Iic (-168)) t ∧
        ‖burntCoords (b.chart burntScale_pos.ne') W t‖≤burntRadius) ∧
    HasFDerivAt (trace b X) (fderiv ℝ (trace b X) p) p ∧
    ∀ h, ‖h‖≤2*‖fderiv ℝ (trace b X) p (scaled h)‖ ∧
      ‖fderiv ℝ (trace b X) p (scaled h)-reference b (scaled h)‖≤1/1000*‖h‖ := by
  have u := (enlarged_labels_fit fr.1.1 hp).1
  have n : ‖p‖<2/10^23 := mem_ball_zero_iff.mp u
  have fits : 2*‖p‖≤burntRadius := by unfold burntRadius; linarith only [n]
  obtain ⟨w,hw,eq⟩ := (fr.1.2 p fits).1
  obtain ⟨df,_,_,tan⟩ := fr.2.2 p u
  refine ⟨⟨fun t => w (t+168),?_,?_⟩,df,fun h => (tan h).2⟩
  · have head : (b.chart burntScale_pos.ne').symm (w 0-burntPoint)=X 0 p := by
      simpa [burntCoords] using eq 0
    simp only [neg_add_cancel,trace,←head,ContinuousLinearEquiv.apply_symm_apply]
    abel
  · intro t ht
    have m : MapsTo (fun t : ℝ => t+168) (Iic (-168)) (Iic 0) :=
      fun s hs => (show s+168≤0 by linarith only [show s≤-168 from hs])
    have d := hw (t+168) (m ht)
    refine ⟨?_,d.2⟩
    simpa [Function.comp_def] using (d.1.scomp t
      ((hasDerivAt_id t).add_const 168).hasDerivWithinAt m)

#print axioms enlarged_labels_fit
#print axioms enlarged_left_realization
end HopfSpec.LeftFrame
