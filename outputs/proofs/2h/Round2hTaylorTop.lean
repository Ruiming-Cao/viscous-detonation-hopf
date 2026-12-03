import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem topExample : fastStep 0 0 21 = true := by decide +kernel
#print axioms topExample
end HopfSpec.Round2hTaylor.Arc671
