import Round2hTaylorArc
import Round2hTaylorPassage
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem tube8 : tubeCheck physical (table 8 0) (table 8 1) (1/128)=true := by decide +kernel
theorem end8 : endCheck (table 8 0) (table 8 1) (out 8) 21=true := by decide +kernel
theorem tube9 : tubeCheck physical (table 9 0) (table 9 1) (1/128)=true := by decide +kernel
theorem end9 : endCheck (table 9 0) (table 9 1) (out 9) 21=true := by decide +kernel
theorem tube10 : tubeCheck physical (table 10 0) (table 10 1) (1/128)=true := by decide +kernel
theorem end10 : endCheck (table 10 0) (table 10 1) (out 10) 21=true := by decide +kernel
theorem tube11 : tubeCheck physical (table 11 0) (table 11 1) (1/128)=true := by decide +kernel
theorem end11 : endCheck (table 11 0) (table 11 1) (out 11) 21=true := by decide +kernel
end HopfSpec.Round2hTaylor.Arc671
