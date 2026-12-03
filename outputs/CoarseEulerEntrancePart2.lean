import CoarseEulerEntranceTest
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem entrancePart2 : allN (fun j => entranceOK (entranceIndex 2 j)) 32=true := by decide +kernel
end HopfSpec.CoarseEulerData
