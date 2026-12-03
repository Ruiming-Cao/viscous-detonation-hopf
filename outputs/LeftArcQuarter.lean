import LeftArcNodes
import LeftQuarterFlow
import LeftArcRemainder

noncomputable section
namespace HopfSpec.LeftArc

/-- One and the same exact nonlinear flow and one and the same linear
    fundamental matrix work on every local shooting box of the left batch. -/
theorem corrected_quarter_segments :
    ∃ (U : NodeEvolution) (L : ℝ → StateOperator), NodeFlow baseField U ∧
      L 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1) ∧
      ∀ (i : Fin 352) (x : ProfilePoint), ‖x-LeftArcNodes.corrected i.castSucc‖ ≤ 1/10^14 →
        ∀ t ∈ quarter, ‖U t x‖ ≤ 38*‖x‖ ∧
          HasFDerivAt (U t) (fderiv ℝ (U t) x) x ∧ ‖fderiv ℝ (U t) x‖ ≤ 71 ∧
          ‖U t x-L t x‖ ≤ 1/250000*‖x‖ ∧
          ‖fderiv ℝ (U t) x-L t‖ ≤ 1/140000 := by
  obtain ⟨⟨U,flow⟩,_⟩ := signed_node_flows
  obtain ⟨L,l0,leq⟩ := linear_reference
  refine ⟨U,L,flow,l0,leq,?_⟩
  intro i x hbox
  have hx := LeftArcNodes.corrected_entry hbox
  obtain ⟨V,v0,vd,veq⟩ := flow.variation x hx
  have value s (hs : s ∈ quarter) : V s=fderiv ℝ (U s) x :=
    ((vd s (quarter_subset hs)).1.fderiv).symm
  intro t ht
  have h := quarter_node_bounds flow hx ht
  have r := local_remainders flow hx v0 veq l0 leq
    (fun s hs => (quarter_node_bounds flow hx hs).1)
    (fun s hs => (value s hs) ▸ (quarter_node_bounds flow hx hs).2.2) ht
  exact ⟨h.1,h.2.1,h.2.2,r.1,(value t ht) ▸ r.2⟩

#print axioms corrected_quarter_segments
end HopfSpec.LeftArc
