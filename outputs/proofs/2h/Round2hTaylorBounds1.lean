import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube4 : tubeCheck physical (table 4 0) (table 4 1) (1/128)=true := by decide +kernel
theorem end4 : endCheck (table 4 0) (table 4 1) (out 4) 21=true := by decide +kernel
theorem tube5 : tubeCheck physical (table 5 0) (table 5 1) (1/128)=true := by decide +kernel
theorem end5 : endCheck (table 5 0) (table 5 1) (out 5) 21=true := by decide +kernel
theorem tube6 : tubeCheck physical (table 6 0) (table 6 1) (1/128)=true := by decide +kernel
theorem end6 : endCheck (table 6 0) (table 6 1) (out 6) 21=true := by decide +kernel
theorem tube7 : tubeCheck physical (table 7 0) (table 7 1) (1/128)=true := by decide +kernel
theorem end7 : endCheck (table 7 0) (table 7 1) (out 7) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
