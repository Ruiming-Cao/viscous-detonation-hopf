import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube16 : tubeCheck physical (table 16 0) (table 16 1) (1/128)=true := by decide +kernel
theorem end16 : endCheck (table 16 0) (table 16 1) (out 16) 21=true := by decide +kernel
theorem tube17 : tubeCheck physical (table 17 0) (table 17 1) (1/128)=true := by decide +kernel
theorem end17 : endCheck (table 17 0) (table 17 1) (out 17) 21=true := by decide +kernel
theorem tube18 : tubeCheck physical (table 18 0) (table 18 1) (1/128)=true := by decide +kernel
theorem end18 : endCheck (table 18 0) (table 18 1) (out 18) 21=true := by decide +kernel
theorem tube19 : tubeCheck physical (table 19 0) (table 19 1) (1/128)=true := by decide +kernel
theorem end19 : endCheck (table 19 0) (table 19 1) (out 19) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
