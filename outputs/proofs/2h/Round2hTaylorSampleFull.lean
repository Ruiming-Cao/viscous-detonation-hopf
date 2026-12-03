import Round2hTaylorArc00B0
import Round2hTaylorArc00B1
import Round2hTaylorSampleInitial
namespace HopfSpec.Round2hTaylor.Sample
theorem checkPoint : check physical (table 0) (1/128) 16 64 22 = true := Arc671.numeric0_0
theorem checkTube : check physical (table 1) (1/128) 16 64 22 = true := Arc671.numeric0_1
#print axioms checkPoint
#print axioms checkTube
end HopfSpec.Round2hTaylor.Sample
