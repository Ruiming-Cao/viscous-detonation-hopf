import CoarseEulerEntranceTest
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem entrancePart1 : allN (fun j => entranceOK (entranceIndex 1 j)) 32=true := by decide +kernel
end HopfSpec.CoarseEulerData
