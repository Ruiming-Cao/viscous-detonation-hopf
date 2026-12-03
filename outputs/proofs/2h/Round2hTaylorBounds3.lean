import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube12 : tubeCheck physical (table 12 0) (table 12 1) (1/128)=true := by decide +kernel
theorem end12 : endCheck (table 12 0) (table 12 1) (out 12) 21=true := by decide +kernel
theorem tube13 : tubeCheck physical (table 13 0) (table 13 1) (1/128)=true := by decide +kernel
theorem end13 : endCheck (table 13 0) (table 13 1) (out 13) 21=true := by decide +kernel
theorem tube14 : tubeCheck physical (table 14 0) (table 14 1) (1/128)=true := by decide +kernel
theorem end14 : endCheck (table 14 0) (table 14 1) (out 14) 21=true := by decide +kernel
theorem tube15 : tubeCheck physical (table 15 0) (table 15 1) (1/128)=true := by decide +kernel
theorem end15 : endCheck (table 15 0) (table 15 1) (out 15) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
