import CoarseEulerStepTest
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem stepPart18 : allN (fun j => passAt (stepIndex 18 j)) 32=true := by decide +kernel
end HopfSpec.CoarseEulerData
