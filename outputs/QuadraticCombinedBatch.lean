import TransitionCombinedBatch
import QuadraticMatchingAction

noncomputable section
namespace HopfSpec.QuadraticMatching
open FrozenMatching LeftArc.WeightedBatch TransitionQuarter
open private weighted_add in HopfSpec.TransitionMatching.first_416

theorem archived_on_centers : onCenters TransitionMatching.archivedCenters := by
  intro i
  exact ⟨TransitionMatching.archived_new (QuadraticBudget.initial i),
         TransitionMatching.archived_new (QuadraticBudget.terminal i)⟩

theorem archived_in_boxes : inBoxes TransitionMatching.archivedCenters :=
  centers_in_boxes archived_on_centers

def prefixJumps (U : NodeEvolution) (p : NodeArray) : Row → ℝ :=
  TransitionMatching.prefixJumps U p + weightedJumps U p

def prefixTrial (h : NodeArray) : Row → ℝ :=
  TransitionMatching.prefixTrial h + transfer (trialAction h)

/-- The same physical flow, now on all weighted shooting rows through node 464. -/
theorem first_464 :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧ QuarterFlow U ∧
      (∀ q : Row, |prefixJumps U TransitionMatching.archivedCenters q|/(rowWeight q : ℝ)
        ≤ 43127/100000) ∧
      ∀ p : NodeArray, inFirstBoxes p → TransitionMatching.inBoxes p → inBoxes p →
        DifferentiableAt ℝ (prefixJumps U) p ∧
        ∀ h : NodeArray, unitDirections h → ∀ q : Row,
          |fderiv ℝ (prefixJumps U) p h q-prefixTrial h q|/(rowWeight q : ℝ)
            ≤ 103302/10^6 := by
  obtain ⟨U,unit,flow,oldC,oldD⟩ := TransitionMatching.first_416
  have hw (q : Row) : 0 < (rowWeight q : ℝ) := Rat.cast_pos.mpr (rowWeight_pos q)
  refine ⟨U,unit,flow,?_,?_⟩
  · intro q
    exact (weighted_add (hw q) (oldC q) (center_bound flow archived_on_centers q)).trans_eq (by norm_num)
  · intro p h₁ h₂ h₃
    obtain ⟨dp,a⟩ := oldD p h₁ h₂
    obtain ⟨db,b⟩ := derivative_bound flow h₃
    have da := dp.hasFDerivAt
    have sum := da.add db
    refine ⟨sum.differentiableAt,fun h hh q => ?_⟩
    have eqn :
        fderiv ℝ (prefixJumps U) p h q-prefixTrial h q =
          (fderiv ℝ (TransitionMatching.prefixJumps U) p h q-TransitionMatching.prefixTrial h q)+
          (fderiv ℝ (weightedJumps U) p h q-transfer (trialAction h) q) := by
      change ((fderiv ℝ (fun p => TransitionMatching.prefixJumps U p + weightedJumps U p) p) h) q - _ = _
      simp only [sum.fderiv,db.fderiv,ContinuousLinearMap.add_apply,prefixTrial,Pi.add_apply]
      abel
    rw [eqn]
    exact (weighted_add (hw q) (a h hh q) (b h hh q)).trans_eq (by norm_num)

#print axioms archived_in_boxes
#print axioms first_464
end HopfSpec.QuadraticMatching
