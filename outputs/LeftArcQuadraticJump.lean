import LeftArcQuarter

noncomputable section
open Set Metric
namespace HopfSpec.LeftArc

/-- The bound scales with the individual shooting node, including at zero. -/
theorem quadratic_flow_error {U : NodeEvolution} (flow : NodeFlow baseField U)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) {t : ℝ} (ht : t ∈ quarter) :
    ‖U t x-L t x‖ ≤ 17905600*‖x‖^2 := by
  have size s (hs : s ∈ quarter) := (quarter_node_bounds flow hx hs).1
  have small : 38*‖x‖ ≤ 1/100 := by linarith only [hx]
  have err := compare_linear (u := fun s => U s x) (du := fun s => baseField (U s x))
    (ε := (3100*(38*‖x‖))*(38*‖x‖)) (by positivity)
    (fun s hs => (flow.trajectory x hx s (quarter_subset hs)).mono quarter_subset)
    (leq x) (by change U 0 x=L 0 x; rw [flow.initial,l0]; rfl)
    (fun s hs => (field_quadratic_at (size s hs) small).trans
      (mul_le_mul_of_nonneg_left (size s hs) (by positivity))) ht
  exact err.trans_eq (by ring)

/-- A certified matrix approximation and the rational next node give an
    a posteriori bound on the *true* local shooting residual. -/
theorem quarter_jump_bound {U : NodeEvolution} (flow : NodeFlow baseField U)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    (i : Fin 352) (M : StateOperator) {δ : ℝ} (hm : ‖L (1/4)-M‖ ≤ δ) :
    let x := LeftArcNodes.corrected i.castSucc
    let y := LeftArcNodes.corrected i.succ
    ‖U (1/4) x-y‖ ≤ ‖M x-y‖+δ*‖x‖+17905600*‖x‖^2 := by
  dsimp only
  let x := LeftArcNodes.corrected i.castSucc
  let y := LeftArcNodes.corrected i.succ
  have hx : ‖x‖ ≤ 2/10^13 :=
    (LeftArcNodes.center_bounds i.castSucc).2.trans (by norm_num)
  have e := quadratic_flow_error flow l0 leq hx (t := 1/4) (show (1/4:ℝ)∈quarter from
    ⟨by norm_num,le_rfl⟩)
  have m : ‖L (1/4) x-M x‖ ≤ δ*‖x‖ :=
    ((L (1/4)-M).le_opNorm x).trans (mul_le_mul_of_nonneg_right hm (norm_nonneg _))
  have h := norm_sub_le_norm_sub_add_norm_sub (U (1/4) x) (L (1/4) x) y
  have h' := norm_sub_le_norm_sub_add_norm_sub (L (1/4) x) (M x) y
  change ‖U (1/4) x-y‖ ≤ ‖M x-y‖+δ*‖x‖+17905600*‖x‖^2
  linarith only [h,h',m,e]

/-- Along a node direction with small first two matrix powers, the degree-one
    Taylor path controls intermediate states, including between mesh points. -/
theorem directional_flow_error {U : NodeEvolution} (flow : NodeFlow baseField U)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13) (h1 : ‖baseMatrix x‖ ≤ ‖x‖)
    (h2 : ‖baseMatrix (baseMatrix x)‖ ≤ ‖x‖/2) {t : ℝ} (ht : t ∈ quarter) :
    ‖U t x‖ ≤ 2*‖x‖ ∧ ‖U t x-L t x‖ ≤ 49600*‖x‖^2 := by
  let p (s : ℝ) := x+s • baseMatrix x
  have tube s (hs : s ∈ quarter) : ‖U s x‖ ≤ 2*‖x‖ := by
    have bnd w (hw : w ∈ quarter) : ‖baseMatrix x-baseMatrix (p w)‖ ≤ ‖x‖/8 := by
      simp only [p,map_add,map_smul,sub_add_cancel_left, norm_neg,norm_smul,
        Real.norm_eq_abs,abs_of_nonneg hw.1]
      nlinarith only [mul_le_mul hw.2 h2 (norm_nonneg _) (by norm_num)]
    have v := compare_linear (u := p) (du := fun _ => baseMatrix x) (by positivity : 0≤‖x‖/8)
      (fun w _ => by
        simpa [p] using (((hasDerivAt_id w).smul_const (baseMatrix x)).const_add x).hasDerivWithinAt)
      (leq x) (by simp [p,l0]) bnd hs
    have pa := norm_add_le x (s • baseMatrix x)
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg hs.1] at pa
    have small := quadratic_flow_error flow l0 leq hx hs
    have d := norm_le_norm_add_norm_sub (L s x) (U s x)
    have d' := norm_le_norm_add_norm_sub (p s) (L s x)
    rw [norm_sub_rev (L s x) (U s x)] at d
    change ‖p s‖ ≤ _ at pa
    nlinarith only [d,d',small,v,pa,mul_le_mul hs.2 h1 (norm_nonneg _) (by norm_num),
      mul_le_mul_of_nonneg_right hx (norm_nonneg x),norm_nonneg x]
  refine ⟨tube t ht,?_⟩
  have err := compare_linear (u := fun s => U s x) (du := fun s => baseField (U s x))
    (ε := (3100*(2*‖x‖))*(2*‖x‖)) (by positivity)
    (fun s hs => (flow.trajectory x hx s (quarter_subset hs)).mono quarter_subset)
    (leq x) (by change U 0 x=L 0 x; rw [flow.initial,l0]; rfl)
    (fun s hs => (field_quadratic_at (tube s hs) (by linarith only [hx])).trans
      (mul_le_mul_of_nonneg_left (tube s hs) (by positivity))) ht
  exact err.trans_eq (by ring)

#print axioms directional_flow_error
#print axioms quadratic_flow_error
#print axioms quarter_jump_bound
end HopfSpec.LeftArc
