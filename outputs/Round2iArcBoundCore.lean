import Round2iArcData
import Round2iChain
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0

local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff
def Bound (s : Fin 32) : Prop :=
  (∀ k : Fin 4, inlet (table s 0) k=state s 0 k) ∧
  (∀ j k : Fin 4, inlet (dir s 0 j) k=columns s 0 j k) ∧
  strictJetCheck (table s 0) (table s 1) (dir s 0) (dir s 1)=true ∧
  endCheck (table s 0) (table s 1) (state s 3) 17=true ∧
  (∀ j : Fin 4, endCheck (dir s 0 j) (dir s 1 j) (columns s 3 j) 17=true)
instance (s : Fin 32) : Decidable (Bound s) := by unfold Bound; infer_instance
end HopfSpec.Round2iArc
