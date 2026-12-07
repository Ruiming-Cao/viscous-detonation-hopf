import Round2acPhysical
import Mathlib.Topology.Connected.Clopen

noncomputable section
open Set Filter Topology
namespace HopfSpec.MixedReport.Continuation
open LeftFrame ParamModes

/-- Independent choices of the exact tail solve identical matching equations whenever
the inlet label is in their common certified domain. -/
theorem exact_choices_conditions {a : ℝ} (ha : a∈Icc leftParam rightParam)
    {b : SaddleBlocks} {X Y : ℝ → CutoffPoint → ProfilePoint}
    (hX : ExactTailCoordinates a b X) (hY : ExactTailCoordinates a b Y)
    (H : SegmentEndpoints) (z : RowArray) (hp : 2*‖free b (nodes z 0)‖≤burntRadius) :
    systemConditions b X H z ↔ systemConditions b Y H z := by
  have eqn := exact_tail_unique ha hX hY hp (by rfl : 0≤(0:ℝ))
  simp only [systemConditions,graphRows,trace,eqn]

/-- On a connected overlap of parameter domains, a single shared root determines
both continuous sections if the first section locally isolates the root at each
coincidence. The isolating neighborhoods are in parameter times node space. -/
theorem eqOn_connected_overlap {I : Set ℝ} (hI : IsPreconnected I)
    (R : ℝ → RowArray → Prop) (f g : ℝ → RowArray)
    (hf : ContinuousOn f I) (hg : ContinuousOn g I) (roots : ∀ a∈I, R a (g a))
    (unique : ∀ a∈I, f a=g a → ∀ᶠ p : ℝ × RowArray in 𝓝 (a,f a),
      R p.1 p.2 → p.2=f p.1) {a₀ : ℝ} (ha₀ : a₀∈I) (seed : f a₀=g a₀) :
    EqOn f g I := by
  letI : PreconnectedSpace I := isPreconnected_iff_preconnectedSpace.mp hI
  let C : Set I := {s | f s = g s}
  have hc : IsClosed C := isClosed_eq hf.restrict hg.restrict
  have ho : IsOpen C := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have eqn : f t=g t := ht
    have near : Tendsto (fun s : I => ((s:ℝ),g s)) (𝓝 t) (𝓝 ((t:ℝ),f t)) := by
      rw [eqn]
      exact continuous_subtype_val.continuousAt.tendsto.prodMk_nhds hg.restrict.continuousAt.tendsto
    filter_upwards [near.eventually (unique t t.property eqn)] with s hs
    exact (hs (roots s s.property)).symm
  have full := (show IsClopen C from ⟨hc,ho⟩).eq_univ (show C.Nonempty from ⟨⟨a₀,ha₀⟩,seed⟩)
  intro a ha
  exact (show (⟨a,ha⟩ : I)∈C by rw [full]; exact mem_univ _)

/-- A smooth scalar test on precisely the benchmark parameter interval. The base
Jacobian is the identity; there is nevertheless no real root at the right endpoint. -/
theorem simple_base_fold :
    let F := fun a x : ℝ => x^2+a-11/4
    F leftParam (1/2)=0 ∧ HasDerivAt (F leftParam) 1 (1/2) ∧
    F (11/4) 0=0 ∧ HasDerivAt (F (11/4)) 0 0 ∧ ¬∃ x, F rightParam x=0 := by
  dsimp only
  refine ⟨by norm_num [leftParam],?_,by norm_num,?_,?_⟩
  · convert (((hasDerivAt_id (1/2:ℝ)).pow 2).add_const leftParam).sub_const (11/4) using 1
    norm_num
  · convert (((hasDerivAt_id (0:ℝ)).pow 2).add_const (11/4:ℝ)).sub_const (11/4) using 1
    norm_num
  · rintro ⟨x,hx⟩
    unfold rightParam at hx
    nlinarith [sq_nonneg x]

#print axioms exact_choices_conditions
#print axioms eqOn_connected_overlap
#print axioms simple_base_fold
end HopfSpec.MixedReport.Continuation
