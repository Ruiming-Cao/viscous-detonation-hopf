import Restart1Moving
import Restart1Slice
import Round2adMovingTrace

noncomputable section
open Set Filter Topology Metric
open scoped BoundedContinuousFunction
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes FrozenGreen

theorem exact_family_of_selected_derivative {X₀ : TailPath} (fr : Frame baseBlocks X₀)
    {p : CutoffPoint} (hp : 2*‖p‖ < burntRadius/2) {D : Labels →L[ℝ] Curves}
    (der : HasStrictFDerivAt (selected baseBlocks) D (leftParam,p)) :
    ∃ (X : ℝ → TailPath) (B : Labels →L[ℝ] ProfilePoint),
      X leftParam=X₀ ∧ (∀ a∈Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (X a)) ∧
      HasStrictFDerivAt (fun q : Labels => X q.1 0 q.2) B (leftParam,p) ∧
      ∀ᶠ q : Labels in 𝓝 (leftParam,p), ∃ w, BurntTrapped q.1 (modalChart q.1) burntRadius w ∧
        ∀ t≥0, burntCoords (modalChart q.1) w (-t)=X q.1 t q.2 := by
  obtain ⟨G,cg,mid,labels,_,B,dg⟩ := moving_trace hp der
  obtain ⟨Y,Y₀,exactY⟩ := exact_tail_family fr.1
  let X (a : ℝ) := if a∈Icc leftParam rightParam then Y a else movingPath G a
  have small : ∀ᶠ q : Labels in 𝓝 (leftParam,p), 2*‖q.2‖<burntRadius/2 :=
    (show Continuous (fun q : Labels => 2*‖q.2‖) by fun_prop).continuousAt (Iio_mem_nhds hp)
  have gnear : Tendsto G (𝓝 (leftParam,p)) (𝓝 (leftParam,p)) := by simpa only [mid] using cg.tendsto
  have hm := physicalBlocks_matrix (by norm_num [leftParam] : 0<leftParam)
  have jointly : ∀ᶠ q : Labels in 𝓝 (leftParam,p),
      (∀ t≥0, movingPath G q.1 t q.2=X q.1 t q.2) ∧
      ∃ w, BurntTrapped q.1 (modalChart q.1) burntRadius w ∧
        ∀ t≥0, burntCoords (modalChart q.1) w (-t)=X q.1 t q.2 := by
    filter_upwards [labels,gnear.eventually (selected_near hm hp),gnear.eventually small,small,
      (continuous_fst.tendsto (leftParam,p)).eventually chart_comparison] with q h rep sz szq comp
    obtain ⟨w,hw,v,_,_⟩ := rep
    rw [h.1] at hw
    have trapped := moving_trapped comp (by linarith only [sz]) hw
    have coord t (ht : 0≤t) : burntCoords (modalChart q.1) w (-t)=movingPath G q.1 t q.2 := by
      have val := v t
      rw [max_eq_left ht] at val
      change (modalChart q.1).symm (w (-t)-burntPoint)=
        (modalChart q.1).symm (baseChart (selected baseBlocks (G q) t))
      rw [val]
      simp [burntCoords]
    have label : free (physicalBlocks q.1) (w 0-burntPoint)=q.2 := by
      have val := v 0
      simp only [max_self,neg_zero] at val
      have original : originalTrace (G q)=w 0-burntPoint := by
        simp only [originalTrace,val,burntCoords,ContinuousLinearEquiv.apply_symm_apply]
      have eqn := h.2
      simpa only [movingLabel,h.1,original] using eqn
    have eqn t (ht : 0≤t) : movingPath G q.1 t q.2=X q.1 t q.2 := by
      by_cases inside : q.1∈Icc leftParam rightParam
      · rw [show X q.1=Y q.1 from if_pos inside,←coord t ht]
        exact moving_tail_identification inside (exactY _ inside) trapped
          (by linarith only [szq,show 0≤burntRadius by norm_num [burntRadius]]) label t ht
      · rw [show X q.1=movingPath G q.1 from if_neg inside]
    exact ⟨eqn,w,trapped,fun t ht => (coord t ht).trans (eqn t ht)⟩
  exact ⟨X,B,(show X leftParam=Y leftParam from if_pos base_mem).trans Y₀,
    fun a ha => (show X a=Y a from if_pos ha).symm ▸ exactY a ha,
    dg.congr_of_eventuallyEq (jointly.mono fun _ h => h.1 0 le_rfl),jointly.mono fun _ h => h.2⟩

#print axioms exact_family_of_selected_derivative
end HopfSpec.MixedReport.Parametric
