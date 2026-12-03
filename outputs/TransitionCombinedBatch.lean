import TransitionArchivedCenters
import TransitionMatchingAction
import TransitionMatchingCompatibility

noncomputable section
namespace HopfSpec.TransitionMatching
open FrozenMatching LeftArc.WeightedBatch TransitionQuarter

theorem archived_on_centers : onCenters archivedCenters := by
  intro i
  exact ⟨archived_new (TransitionBudget.base (by decide) i),
         archived_new (TransitionBudget.next (by decide) i)⟩

theorem archived_in_boxes : inFirstBoxes archivedCenters ∧ inBoxes archivedCenters := by
  refine ⟨archived_first_boxes,fun i => ?_⟩
  rw [(archived_on_centers i).1,sub_self,norm_zero]
  exact (Rat.cast_pos.mpr (nodeWeight_pos _)).le

def prefixJumps (U : NodeEvolution) (p : NodeArray) : Row → ℝ :=
  FrozenMatching.weightedJumps U p + TransitionMatching.weightedJumps U p

def prefixTrial (h : NodeArray) : Row → ℝ :=
  firstTransfer (FrozenMatching.trialAction h) + transfer (TransitionMatching.trialAction h)

private theorem weighted_add {a b x y w : ℝ} (hw : 0 < w)
    (ha : |a|/w ≤ x) (hb : |b|/w ≤ y) : |a+b|/w ≤ x+y := by
  exact ((div_le_div_of_nonneg_right (abs_add_le a b) hw.le).trans_eq (add_div ..)).trans
    (add_le_add ha hb)

/-- A single physical flow for the first 416 shooting rows of four components each.
    The residual and differential act through the original frozen preconditioner. -/
theorem first_416 :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧ QuarterFlow U ∧
      (∀ q : Row, |prefixJumps U archivedCenters q|/(rowWeight q : ℝ) ≤ 42927/100000) ∧
      ∀ p : NodeArray, inFirstBoxes p → inBoxes p →
        DifferentiableAt ℝ (prefixJumps U) p ∧
        ∀ h : NodeArray, unitDirections h → ∀ q : Row,
          |fderiv ℝ (prefixJumps U) p h q-prefixTrial h q|/(rowWeight q : ℝ) ≤ 7302/10^6 := by
  obtain ⟨U,unit,flow⟩ := exists_common_flow
  have hw (q : Row) : 0 < (rowWeight q : ℝ) := Rat.cast_pos.mpr (rowWeight_pos q)
  refine ⟨U,unit,flow,?_,?_⟩
  · intro q
    have a : |FrozenMatching.weightedJumps U archivedCenters q|/(rowWeight q : ℝ) ≤ 22207/100000 := by
      simpa only [FrozenMatching.weightedJumps,archived_jumps] using old_center_vector unit q
    exact (weighted_add (hw q) a (center_bound flow archived_on_centers q)).trans_eq (by norm_num)
  · intro p h₁ h₂
    obtain ⟨da,a⟩ := first_batch_derivative unit h₁
    obtain ⟨db,b⟩ := derivative_bound flow h₂
    have sum := da.add db
    refine ⟨sum.differentiableAt,fun h hh q => ?_⟩
    have equality :
        fderiv ℝ (prefixJumps U) p h q-prefixTrial h q =
          (fderiv ℝ (FrozenMatching.weightedJumps U) p h q-firstTransfer (FrozenMatching.trialAction h) q)+
          (fderiv ℝ (TransitionMatching.weightedJumps U) p h q-transfer (TransitionMatching.trialAction h) q) := by
      change ((fderiv ℝ (fun p => FrozenMatching.weightedJumps U p + TransitionMatching.weightedJumps U p) p) h) q - _ = _
      simp only [sum.fderiv,da.fderiv,db.fderiv,ContinuousLinearMap.add_apply,prefixTrial,Pi.add_apply]
      abel
    rw [equality]
    exact (weighted_add (hw q) (a h hh q) (b h hh q)).trans_eq (by norm_num)

#print axioms archived_in_boxes
#print axioms first_416
end HopfSpec.TransitionMatching
