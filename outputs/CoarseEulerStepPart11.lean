import CoarseEulerStepTest
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem stepPart11 : allN (fun j => passAt (stepIndex 11 j)) 32=true := by decide +kernel
end HopfSpec.CoarseEulerData
