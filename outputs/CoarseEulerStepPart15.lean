import CoarseEulerStepTest
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem stepPart15 : allN (fun j => passAt (stepIndex 15 j)) 32=true := by decide +kernel
end HopfSpec.CoarseEulerData
