import Round2tData00
import Round2tData01
import Round2tData02
import Round2tData03
import Round2tData04
import Round2tData05
import Round2tData06
import Round2tData07
import Round2tData08
import Round2tData09
import Round2tData10
import Round2tData11
import Round2tData12
import Round2tData13
import Round2tData14
import Round2tData15
import Round2sNodes

namespace HopfSpec.HotPoly
open Round2sNodes

def panel : Fin 16 → Curve := ![panel00,panel01,panel02,panel03,panel04,panel05,panel06,panel07,panel08,panel09,panel10,panel11,panel12,panel13,panel14,panel15]

theorem panel_data (j : Fin 16) : DataOK (panel j) := by
  fin_cases j
  · exact data00
  · exact data01
  · exact data02
  · exact data03
  · exact data04
  · exact data05
  · exact data06
  · exact data07
  · exact data08
  · exact data09
  · exact data10
  · exact data11
  · exact data12
  · exact data13
  · exact data14
  · exact data15

set_option maxRecDepth 24000
set_option maxHeartbeats 0

theorem panel_initial : entryOK 0 (endpointQ (panel 0) (-1)) := by decide +kernel
theorem panel_terminal : exitOKAt 0 (endpointQ (panel 15) 1) (2/10^19) := by decide +kernel
theorem panel_linkQ : ∀ j : Fin 15, ∀ k : Fin 4,
    |endpointQ (panel j.castSucc) 1 k - endpointQ (panel j.succ) (-1) k|≤(1/10^32 : ℚ) := by decide +kernel

#print axioms panel_linkQ
#print axioms panel_initial
#print axioms panel_terminal
end HopfSpec.HotPoly
