import TransitionScaledFlow

noncomputable section
open Set Metric Filter
open scoped NNReal Topology
namespace HopfSpec.TransitionQuarter
open LeftArc

theorem overlap {U W : NodeEvolution} (old : WideFlow U) (new : QuarterFlow W)
    {x : ProfilePoint} (hx : ‖x‖ ≤ entryRadius) {t : ℝ} (ht : t∈quarter) : W t x=U t x := by
  have hx' := hx.trans (by norm_num [entryRadius,quarterEntry] : entryRadius ≤ quarterEntry)
  have d := dist_le_of_trajectories_ODE_of_mem (s := fun _ => closedBall (0:ProfilePoint) (1/10000:ℝ))
    (fun _ _ => baseField_lip_on (by norm_num) le_rfl)
    (fun s hs => (new.trajectory x hx' s hs).continuousWithinAt)
    (fun s hs => (new.trajectory x hx' s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin
      (Icc_mem_nhdsGE_of_mem hs))
    (fun s hs => mem_closedBall_zero_iff.mpr ((new.growth x hx' s (Ico_subset_Icc_self hs)).trans
      ((mul_le_mul_of_nonneg_left hx (by norm_num : (0:ℝ)≤71)).trans (by norm_num [entryRadius]))))
    (fun s hs => ((old.trajectory x hx s (quarter_subset hs)).mono quarter_subset).continuousWithinAt)
    (fun s hs => ((old.trajectory x hx s (quarter_subset (Ico_subset_Icc_self hs))).mono
      quarter_subset).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (fun s hs => mem_closedBall_zero_iff.mpr ((old.quarter_bounds hx (Ico_subset_Icc_self hs)).1.trans
      ((mul_le_mul_of_nonneg_left hx (by norm_num : (0:ℝ)≤71)).trans (by norm_num [entryRadius]))))
    (le_refl _) t ht
  simpa only [new.initial,old.initial,dist_self,zero_mul,dist_le_zero] using d

/-- One witness supplies the previous small-ball unit flow and the enlarged
    physical quarter flow. The quarter-time splice preserves all old germs. -/
theorem exists_common_flow : ∃ U : NodeEvolution, NodeFlow baseField U ∧ QuarterFlow U := by
  classical
  obtain ⟨U,old⟩ := exists_wide_flow
  obtain ⟨W,new⟩ := exists_quarter_flow
  let Z : NodeEvolution := fun t => if t∈quarter then W t else U t
  have zero : (0:ℝ)∈quarter := ⟨le_rfl,by norm_num⟩
  have same {t : ℝ} (ht : t∈quarter) : Z t=W t := if_pos ht
  have orig {x : ProfilePoint} (hx : ‖x‖ ≤ entryRadius) (t : ℝ) : Z t x=U t x := by
    by_cases h : t∈quarter
    · rw [same h]; exact overlap old new hx h
    · simp [Z,h]
  have start x : Z 0 x=x := by rw [same zero,new.initial]
  refine ⟨Z,?_,⟨start,?_,?_,?_,?_⟩⟩
  · have sm : (2/10^13:ℝ)<entryRadius := by norm_num [entryRadius]
    let node := old.node
    refine ⟨start,?_,?_,?_⟩
    · intro x hx
      simpa only [orig (hx.trans sm.le)] using node.trajectory x hx
    · intro x hx t ht
      rw [orig (hx.trans sm.le)]
      exact node.growth x hx t ht
    · intro x hx
      obtain ⟨V,v0,reg,veq⟩ := node.variation x hx
      refine ⟨V,v0,?_,?_⟩
      · intro t ht
        have near : Z t =ᶠ[𝓝 x] U t := by
          have ev := continuous_norm.continuousAt (Iio_mem_nhds (hx.trans_lt sm))
          filter_upwards [ev] with y hy using orig (le_of_lt hy) t
        exact ⟨(reg t ht).1.congr_of_eventuallyEq near,(reg t ht).2⟩
      · intro h
        simpa only [orig (hx.trans sm.le)] using veq h
  · intro x hx t ht
    change HasDerivWithinAt (fun s => Z s x) (baseField (Z t x)) _ _
    rw [same ht]
    exact (new.trajectory x hx t ht).congr (fun s hs => congrFun (same hs) x) (congrFun (same ht) x)
  · intro x hx t ht
    rw [same ht]
    exact new.growth x hx t ht
  · intro t ht x y
    rw [same ht]
    exact new.comparison t ht x y
  · intro x hx
    obtain ⟨V,v0,vd,veq⟩ := new.variation x hx
    refine ⟨V,v0,fun t ht => by rw [same ht]; exact vd t ht,?_⟩
    intro h t ht
    change HasDerivWithinAt _ (fderiv ℝ baseField (Z t x) (V t h)) _ _
    rw [same ht]
    exact veq h t ht

#print axioms overlap
#print axioms exists_common_flow
end HopfSpec.TransitionQuarter
