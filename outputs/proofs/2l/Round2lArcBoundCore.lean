import Round2lArcData
namespace HopfSpec.Round2lArc
open Round2hTaylor
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff
def Bound (i : Fin 12) (s : Fin 8) : Prop :=
  (∀ k : Fin 4, inlet (cTable i s 0) k=cState i s 0 k) ∧
  tubeCheck physical (cTable i s 0) (cTable i s 1) (1/32)=true ∧
  endCheck (cTable i s 0) (cTable i s 1) (cState i s 3) (cOrder i-1)=true ∧
  (∀ k : Fin 4, inlet (table i s 0) k=state i s 0 k) ∧
  (∀ j k : Fin 4, inlet (dir i s 0 j) k=columns i s 0 j k) ∧
  strictJetCheck (table i s 0) (table i s 1) (dir i s 0) (dir i s 1)=true ∧
  endCheck (table i s 0) (table i s 1) (state i s 3) 11=true ∧
  (∀ j : Fin 4, endCheck (dir i s 0 j) (dir i s 1 j) (columns i s 3 j) 11=true)
instance (i : Fin 12) (s : Fin 8) : Decidable (Bound i s) := by unfold Bound; infer_instance
end HopfSpec.Round2lArc
