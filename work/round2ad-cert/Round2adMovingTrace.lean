import Round2adRelabel
import Round2adFrozenPaths

noncomputable section
open Filter Topology Set Metric
open scoped BoundedContinuousFunction
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes FrozenGreen

abbrev baseBlocks := physicalBlocks leftParam
abbrev baseChart := baseBlocks.chart burntScale_pos.ne'
def originalTrace (q : Labels) : ProfilePoint := baseChart (selected baseBlocks q 0)
def movingLabel (q : Labels) : CutoffPoint := free (physicalBlocks q.1) (originalTrace q)
def movingPath (G : Labels → Labels) (a t : ℝ) (v : CutoffPoint) : ProfilePoint :=
  ((physicalBlocks a).chart burntScale_pos.ne').symm (baseChart (selected baseBlocks (G (a,v)) t))

theorem moving_trace {p : CutoffPoint} (hp : 2*‖p‖ < burntRadius/2)
    {D : Labels →L[ℝ] Curves} (der : HasStrictFDerivAt (selected baseBlocks) D (leftParam,p)) :
    ∃ G : Labels → Labels,
      ContinuousAt G (leftParam,p) ∧ G (leftParam,p)=(leftParam,p) ∧
      (∀ᶠ q in 𝓝 (leftParam,p), (G q).1=q.1 ∧ movingLabel (G q)=q.2) ∧
      (∀ᶠ v in 𝓝 p, G (leftParam,v)=(leftParam,v)) ∧
      ∃ B : Labels →L[ℝ] ProfilePoint,
        HasStrictFDerivAt (fun q : Labels => movingPath G q.1 0 q.2) B (leftParam,p) := by
  let u : Labels := (leftParam,p)
  have pos : 0<leftParam := by norm_num [leftParam]
  have hm := physicalBlocks_matrix pos
  let E : Curves →L[ℝ] ProfilePoint := BoundedContinuousFunction.evalCLM ℝ 0
  have dt : HasStrictFDerivAt originalTrace ((baseChart.toContinuousLinearMap.comp E).comp D) u :=
    (baseChart.toContinuousLinearMap.comp E).hasStrictFDerivAt.comp u der
  have df := (physical_free_strict pos (originalTrace u)).comp u
    ((ContinuousLinearMap.fst ℝ ℝ CutoffPoint).hasStrictFDerivAt.prodMk dt)
  change HasStrictFDerivAt movingLabel _ u at df
  have ins : ContinuousAt (fun v : CutoffPoint => (leftParam,v)) p :=
    continuousAt_const.prodMk continuousAt_id
  have lab : ∀ᶠ v in 𝓝 p, movingLabel (leftParam,v)=v := by
    filter_upwards [ins.tendsto.eventually (selected_near hm hp)] with v hv
    obtain ⟨w,hw,wt,l,r⟩ := hv
    have cancel := baseChart.symm_apply_apply (selected baseBlocks (leftParam,v) 0)
    funext i
    fin_cases i
    · exact (congrFun cancel 0).trans l
    · exact (congrFun cancel 2).trans r
  obtain ⟨G,B,dG,mid,hg,h0⟩ := inverse_labels df lab
  refine ⟨G,dG.continuousAt,mid,hg,h0,?_⟩
  change G u=u at mid
  have dt' := (show HasStrictFDerivAt originalTrace _ (G u) by simpa only [mid] using dt).comp u dG
  have inv := (physical_inverse_smooth pos (originalTrace (G u))).hasStrictFDerivAt (by simp)
  exact ⟨_,inv.comp u ((ContinuousLinearMap.fst ℝ ℝ CutoffPoint).hasStrictFDerivAt.prodMk dt')⟩

#print axioms moving_trace
end HopfSpec.MixedReport.Parametric
