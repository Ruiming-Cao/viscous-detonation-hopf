import CoarseEulerLinkPart0
import CoarseEulerLinkPart1
import CoarseEulerLinkPart2
import CoarseEulerLinkPart3
import CoarseEulerLinkPart4
import CoarseEulerLinkPart5
import CoarseEulerLinkPart6
import CoarseEulerLinkPart7
import CoarseEulerLinkPart8
import CoarseEulerLinkPart9
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem group_good (g : Group) : groupGood g := by
  fin_cases g
  · exact gg0
  · exact gg1
  · exact gg2
  · exact gg3
  · exact gg4
  · exact gg5
  · exact gg6
  · exact gg7
  · exact gg8
  · exact gg9
  · exact gg10
  · exact gg11
  · exact gg12
  · exact gg13
  · exact gg14
  · exact gg15
  · exact gg16
  · exact gg17
  · exact gg18
  · exact gg19
  · exact gg20
  · exact gg21
  · exact gg22
  · exact gg23
  · exact gg24
  · exact gg25
  · exact gg26
  · exact gg27
  · exact gg28
  · exact gg29
  · exact gg30
  · exact gg31
  · exact gg32
  · exact gg33
  · exact gg34
  · exact gg35
  · exact gg36
  · exact gg37
  · exact gg38
  · exact gg39
  · exact gg40
  · exact gg41
  · exact gg42
  · exact gg43
  · exact gg44
  · exact gg45
  · exact gg46
  · exact gg47
  · exact gg48
  · exact gg49
  · exact gg50
  · exact gg51
  · exact gg52
  · exact gg53
  · exact gg54
  · exact gg55
  · exact gg56
  · exact gg57
  · exact gg58
  · exact gg59
  · exact gg60
  · exact gg61
  · exact gg62
  · exact gg63
  · exact gg64
  · exact gg65
  · exact gg66
  · exact gg67
  · exact gg68
  · exact gg69
  · exact gg70
  · exact gg71
  · exact gg72
  · exact gg73
  · exact gg74
  · exact gg75
  · exact gg76

theorem steps_record (g : Group) (s : Fin (count g)) : steps (record g s.val)=count g := by
  have h := Bool.and_eq_true_iff.mp (at_of_allN (group_good g) s.isLt)
  exact of_decide_eq_true h.1
theorem chain (g : Group) (s : ℕ) (hs : s+1<count g) : enter (record g (s+1))=leave (record g s) := by
  have h := Bool.and_eq_true_iff.mp (at_of_allN (group_good g) (show s<count g by omega))
  have eqn : boxCode (record g (s+1)) 0 = boxCode (record g s) 2 := by
    simpa [not_le.mpr hs] using h.2
  exact congrArg decodeBox eqn
end HopfSpec.CoarseEulerData
