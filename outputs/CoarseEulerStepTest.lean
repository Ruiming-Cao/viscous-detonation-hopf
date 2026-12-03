import CoarseEulerArithmetic
import CoarseEulerLinkTest
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
def passAt (r : Rec) := stepPass (steps r) (enter r) (tube r) (leave r)
def stepIndex (b j : Nat) : Fin 1188 := ⟨(32*b+j)%1188,Nat.mod_lt _ (by decide)⟩
end HopfSpec.CoarseEulerData
