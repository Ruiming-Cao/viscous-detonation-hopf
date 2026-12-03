import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube24 : tubeCheck physical (table 24 0) (table 24 1) (1/128)=true := by decide +kernel
theorem end24 : endCheck (table 24 0) (table 24 1) (out 24) 21=true := by decide +kernel
theorem tube25 : tubeCheck physical (table 25 0) (table 25 1) (1/128)=true := by decide +kernel
theorem end25 : endCheck (table 25 0) (table 25 1) (out 25) 21=true := by decide +kernel
theorem tube26 : tubeCheck physical (table 26 0) (table 26 1) (1/128)=true := by decide +kernel
theorem end26 : endCheck (table 26 0) (table 26 1) (out 26) 21=true := by decide +kernel
theorem tube27 : tubeCheck physical (table 27 0) (table 27 1) (1/128)=true := by decide +kernel
theorem end27 : endCheck (table 27 0) (table 27 1) (out 27) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
