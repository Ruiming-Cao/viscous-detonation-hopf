import CoarseEulerFrozen
import CoarseEulerArithmetic
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
#eval IO.eprintln "begin step0"
example : stepPass (steps 0) (enter 0) (tube 0) (leave 0)=true := by decide +kernel
#eval IO.eprintln "finished step0"
end HopfSpec.CoarseEulerData
