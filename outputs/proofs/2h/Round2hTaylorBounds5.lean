import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube20 : tubeCheck physical (table 20 0) (table 20 1) (1/128)=true := by decide +kernel
theorem end20 : endCheck (table 20 0) (table 20 1) (out 20) 21=true := by decide +kernel
theorem tube21 : tubeCheck physical (table 21 0) (table 21 1) (1/128)=true := by decide +kernel
theorem end21 : endCheck (table 21 0) (table 21 1) (out 21) 21=true := by decide +kernel
theorem tube22 : tubeCheck physical (table 22 0) (table 22 1) (1/128)=true := by decide +kernel
theorem end22 : endCheck (table 22 0) (table 22 1) (out 22) 21=true := by decide +kernel
theorem tube23 : tubeCheck physical (table 23 0) (table 23 1) (1/128)=true := by decide +kernel
theorem end23 : endCheck (table 23 0) (table 23 1) (out 23) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
