import Round2hTaylorSample
namespace HopfSpec.Round2hTaylor.Sample
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem startPoint : initialCheck physical (table 0) 16 64 = true := by decide +kernel
theorem startTube : initialCheck physical (table 1) 16 64 = true := by decide +kernel
#print axioms startPoint
#print axioms startTube
end HopfSpec.Round2hTaylor.Sample
