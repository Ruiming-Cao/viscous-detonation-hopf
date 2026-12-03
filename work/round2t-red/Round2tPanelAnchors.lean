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
import Round2tPanelAnchorValues

namespace HopfSpec.PanelIgnition
open ColdPoly HotPoly
set_option maxRecDepth 30000
set_option maxHeartbeats 8000000

theorem anchor00 : anchor panel00.b panel00.e := by
  have b : ival panel00.b (-1) = HotAnchor.bt00 := by decide +kernel
  have e : ival panel00.e (-1) = HotAnchor.et00 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit00
#print axioms anchor00

theorem anchor01 : anchor panel01.b panel01.e := by
  have b : ival panel01.b (-1) = HotAnchor.bt01 := by decide +kernel
  have e : ival panel01.e (-1) = HotAnchor.et01 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit01
#print axioms anchor01

theorem anchor02 : anchor panel02.b panel02.e := by
  have b : ival panel02.b (-1) = HotAnchor.bt02 := by decide +kernel
  have e : ival panel02.e (-1) = HotAnchor.et02 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit02
#print axioms anchor02

theorem anchor03 : anchor panel03.b panel03.e := by
  have b : ival panel03.b (-1) = HotAnchor.bt03 := by decide +kernel
  have e : ival panel03.e (-1) = HotAnchor.et03 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit03
#print axioms anchor03

theorem anchor04 : anchor panel04.b panel04.e := by
  have b : ival panel04.b (-1) = HotAnchor.bt04 := by decide +kernel
  have e : ival panel04.e (-1) = HotAnchor.et04 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit04
#print axioms anchor04

theorem anchor05 : anchor panel05.b panel05.e := by
  have b : ival panel05.b (-1) = HotAnchor.bt05 := by decide +kernel
  have e : ival panel05.e (-1) = HotAnchor.et05 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit05
#print axioms anchor05

theorem anchor06 : anchor panel06.b panel06.e := by
  have b : ival panel06.b (-1) = HotAnchor.bt06 := by decide +kernel
  have e : ival panel06.e (-1) = HotAnchor.et06 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit06
#print axioms anchor06

theorem anchor07 : anchor panel07.b panel07.e := by
  have b : ival panel07.b (-1) = HotAnchor.bt07 := by decide +kernel
  have e : ival panel07.e (-1) = HotAnchor.et07 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit07
#print axioms anchor07

theorem anchor08 : anchor panel08.b panel08.e := by
  have b : ival panel08.b (-1) = HotAnchor.bt08 := by decide +kernel
  have e : ival panel08.e (-1) = HotAnchor.et08 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit08
#print axioms anchor08

theorem anchor09 : anchor panel09.b panel09.e := by
  have b : ival panel09.b (-1) = HotAnchor.bt09 := by decide +kernel
  have e : ival panel09.e (-1) = HotAnchor.et09 := by decide +kernel
  unfold anchor leftValue; rw [b,e]; simpa only [D, Int.cast_pow, Int.cast_ofNat,HotAnchor.fittedAnchor] using HotAnchor.fit09
#print axioms anchor09

end HopfSpec.PanelIgnition
