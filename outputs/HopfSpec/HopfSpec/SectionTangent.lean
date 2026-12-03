import HopfSpec.FastVariation

noncomputable section
open Set Metric
namespace HopfSpec

/-- The full centered state at the section four spatial units after entry. -/
def sectionState (d : FirstJoinData) (p : CutoffPoint) := d.forward 1 (outerNode d p)

private theorem oneU : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩

theorem section_state_tangent (d : FirstJoinData) (cert : UpstreamControl d)
    {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth) (axis : CutoffPoint) :
    let G := Real.exp d.modes.gp
    let v := Real.exp (-d.modes.gp) • (fderiv ℝ (d.left 1) p axis)
    let P := fastPhysical d.modes
    DifferentiableAt ℝ (sectionState d) p ∧
      |P (fderiv ℝ (sectionState d) p axis)/G^4-P v| ≤ (77/1000)*‖tangentWeight v‖ := by
  let l := d.left 1 p-burntPoint
  let q := firstJoinRoot d p
  let r := outerNode d p
  have re := upstream_reentry d cert hp
  have l0 : ‖l‖ ≤ 2/10^13 := (upstream_residual_bound d cert hp).1.trans (by norm_num)
  have q0 : ‖q‖ ≤ 2/10^13 := (re.1 1 oneU).trans (by norm_num)
  have r0 : ‖r‖ ≤ 2/10^14 := re.2.1 1 oneU
  have rt s (hs : s ∈ unitSegment) : ‖d.forward s r‖ ≤ 4/10^8 := by
    have fz : d.forward s 0=0 := by simpa using d.advance.growth 0 (by norm_num) s hs
    have ub := arc_forward_lip d (r0.trans (by norm_num)) (by norm_num : ‖(0:ProfilePoint)‖ ≤ 2/10^13) hs
    rw [fz,sub_zero,sub_zero] at ub
    exact ub.trans ((mul_le_mul_of_nonneg_left r0 (by norm_num)).trans (by norm_num))
  let G := Real.exp d.modes.gp
  let v₁ := Real.exp (-d.modes.gp) • (fderiv ℝ (d.left 1) p axis)
  let v₂ := fastTangentStep d l v₁
  let v₃ := fastTangentStep d q v₂
  let v₄ := fastTangentStep d r v₃
  let P := fastPhysical d.modes
  have e₂ := fast_tangent_step d l0 (fun s hs => (re.1 s hs).trans (by norm_num)) v₁
  have e₃ := fast_tangent_step d q0 (fun s hs => (re.2.1 s hs).trans (by norm_num)) v₂
  have e₄ := fast_tangent_step d (r0.trans (by norm_num)) rt v₃
  change ‖tangentWeight v₂‖ ≤ _ ∧ |P v₂-P v₁| ≤ _ at e₂
  change ‖tangentWeight v₃‖ ≤ _ ∧ |P v₃-P v₂| ≤ _ at e₃
  change ‖tangentWeight v₄‖ ≤ _ ∧ |P v₄-P v₃| ≤ _ at e₄
  have diff := (node_flow_derivative d.advance (r0.trans (by norm_num)) oneU).comp p
    ((node_flow_derivative d.advance q0 oneU).comp p (first_join_root_derivative d hp))
  let H := fderiv ℝ (d.forward 1)
  change HasFDerivAt (sectionState d) ((H r).comp ((H q).comp ((H l).comp (fderiv ℝ (d.left 1) p)))) p at diff
  have factor : P (fderiv ℝ (sectionState d) p axis)/G^4=P v₄ := by
    rw [diff.fderiv]
    simp only [ContinuousLinearMap.comp_apply,H,v₄,v₃,v₂,v₁,fastTangentStep,map_smul,smul_eq_mul,G,Real.exp_neg]
    rw [div_eq_mul_inv,←inv_pow]
    ring
  refine ⟨diff.differentiableAt,?_⟩
  change |P (fderiv ℝ (sectionState d) p axis)/G^4-P v₁| ≤ _
  rw [factor,abs_le]
  have a := abs_le.mp e₂.2
  have b := abs_le.mp e₃.2
  have c := abs_le.mp e₄.2
  constructor <;> linarith only [a.1,a.2,b.1,b.2,c.1,c.2,e₂.1,e₃.1]

end HopfSpec
