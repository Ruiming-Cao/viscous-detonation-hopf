import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube0 : tubeCheck physical (table 0 0) (table 0 1) (1/128)=true := by decide +kernel
theorem end0 : endCheck (table 0 0) (table 0 1) (out 0) 21=true := by decide +kernel
theorem tube1 : tubeCheck physical (table 1 0) (table 1 1) (1/128)=true := by decide +kernel
theorem end1 : endCheck (table 1 0) (table 1 1) (out 1) 21=true := by decide +kernel
theorem tube2 : tubeCheck physical (table 2 0) (table 2 1) (1/128)=true := by decide +kernel
theorem end2 : endCheck (table 2 0) (table 2 1) (out 2) 21=true := by decide +kernel
theorem tube3 : tubeCheck physical (table 3 0) (table 3 1) (1/128)=true := by decide +kernel
theorem end3 : endCheck (table 3 0) (table 3 1) (out 3) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
