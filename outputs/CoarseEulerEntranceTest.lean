import CoarseEulerLinks
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0

open TransitionNodes
def entrance (i : Fin 256) := enter (record (groupOf i) 0)
def entranceOK (i : Fin 256) := decide (∀ k : Fin 4,
    ((entrance i k).1:ℚ)/2^42 ≤ raw (node i) k - radius (node i) ∧
    raw (node i) k + radius (node i) ≤ ((entrance i k).2:ℚ)/2^42)
def entranceIndex (b j : Nat) : Fin 256 := ⟨(32*b+j)%256,Nat.mod_lt _ (by decide)⟩
end HopfSpec.CoarseEulerData
