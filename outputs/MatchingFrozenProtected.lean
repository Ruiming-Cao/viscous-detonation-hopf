import MatchingFrozenData
import LeftArcWeightedBatch

noncomputable section
namespace HopfSpec.FrozenMatching
open LeftArc.WeightedBatch

/-- First-batch guarantee for the row-protected frozen candidate, independently
    of the stronger certificate for the raw, unchanged matrix. -/
theorem frozen_protected_first_batch :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧
      ∀ q : Row, |(protect (fun a b => (entry a b : ℝ)) (fun a => (rowWeight a : ℝ))).mulVec
        (embed (jump U)) q| / (rowWeight q : ℝ) ≤ 223/1000 :=
  calibrated_protected _ _ (fun q => by exact_mod_cast rowWeight_pos q)

#print axioms frozen_protected_first_batch
end HopfSpec.FrozenMatching
