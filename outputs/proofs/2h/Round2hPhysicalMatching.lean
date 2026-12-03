import Round2hPrefix
import Round2hFlowPhysical

noncomputable section
open Set
namespace HopfSpec.PhysicalMatching
open FrozenMatching TransitionQuarter LeftArc.WeightedBatch

abbrev endpoint := PhysicalFlow.trajectory endpointTime

private theorem compatible : agreesOnSmallBall endpoint := by
  intro U flow x small
  apply PhysicalFlow.trajectory_of_solution (u:=fun t => U t x)
  · refine ⟨flow.initial _,flow.trajectory x small.le,fun t ht => ?_⟩
    have radius : ‖U t x‖≤71*quarterEntry :=
      (flow.growth x small.le t ht).trans (mul_le_mul_of_nonneg_left small.le (by norm_num))
    have lo (k : Fin 4) := (abs_le.mp ((norm_le_pi_norm (U t x) k).trans radius)).1
    unfold quarterEntry at lo
    constructor
    · unfold MovingChart.volume
      linarith only [lo 0,burntVolume_certified.1]
    · unfold MovingChart.gap ignitionTemp
      linarith only [lo 1,burntTemperature_certified.1]
  · constructor <;> norm_num

theorem endpoint_regular (i : Fin 256) {x : ProfilePoint} (hx : wholeBox i x) :
    DifferentiableAt ℝ endpoint x := by
  let k : Fin 672 := ⟨416+i.val,by omega⟩
  obtain ⟨_,V,_,d,_⟩ := PhysicalFlow.all_quarters_derivative k hx
  exact (d endpointTime (by constructor <;> norm_num)).differentiableAt

/-- Each entry of the same endpoint derivative can be read from a physical
    Jacobi solution with the corresponding coordinate vector as initial value. -/
theorem endpoint_columns (i : Fin 256) {x : ProfilePoint} (hx : wholeBox i x) :
    ∃ J : ℝ → StateOperator, J 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ j, solvesOn (fun t v => fderiv ℝ baseField (PhysicalFlow.trajectory t x) v)
        (fun t => J t (axis j)) 0 endpointTime) ∧ fderiv ℝ endpoint x=J endpointTime := by
  let k : Fin 672 := ⟨416+i.val,by omega⟩
  obtain ⟨_,J,init,d,solve⟩ := PhysicalFlow.all_quarters_derivative k hx
  exact ⟨J,init,fun j => solve (axis j),(d endpointTime (by constructor <;> norm_num)).fderiv⟩

theorem physical_center (hc : centerReports endpoint) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 43007/100000 :=
  prefix_center compatible hc q

/-- Unconditional differentiability even on the box boundary, and the
    remaining numerical requirement for the full 672-segment derivative budget. -/
theorem physical_derivative {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p) :
    DifferentiableAt ℝ (prefixJumps endpoint) p ∧
    (derivativeReports endpoint → ∀ v : NodeArray, unitDirections v → ∀ q : Row,
      |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ) ≤ 7402/10^6) :=
  prefix_estimates compatible hp ht fun i => endpoint_regular i (ht i)

#print axioms endpoint_columns
#print axioms physical_center
#print axioms physical_derivative
end HopfSpec.PhysicalMatching
