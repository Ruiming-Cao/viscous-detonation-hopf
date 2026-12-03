import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube28 : tubeCheck physical (table 28 0) (table 28 1) (1/128)=true := by decide +kernel
theorem end28 : endCheck (table 28 0) (table 28 1) (out 28) 21=true := by decide +kernel
theorem tube29 : tubeCheck physical (table 29 0) (table 29 1) (1/128)=true := by decide +kernel
theorem end29 : endCheck (table 29 0) (table 29 1) (out 29) 21=true := by decide +kernel
theorem tube30 : tubeCheck physical (table 30 0) (table 30 1) (1/128)=true := by decide +kernel
theorem end30 : endCheck (table 30 0) (table 30 1) (out 30) 21=true := by decide +kernel
theorem tube31 : tubeCheck physical (table 31 0) (table 31 1) (1/128)=true := by decide +kernel
theorem end31 : endCheck (table 31 0) (table 31 1) (out 31) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
