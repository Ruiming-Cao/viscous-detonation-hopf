import Round2mFirstLinks
import Round2mSeg1Links
import Round2mSeg2Links
import Round2mSeg3Links
import Round2mSeg4Links
import Round2mSeg5Links
import Round2mSeg6Links
import Round2mSeg7Links
import Round2mSeg8Links
import Round2mSeg9Links
import Round2mSeg10Links
import Round2mSeg11Links
import Round2mSeg12Links
import Round2mSeg13Links
import Round2mSeg14Links
import Round2mSeg15Links
import Round2mSeg16Links
import Round2mSeg17Links
namespace HopfSpec.Round2mArc
open Round2jChain PhysicalMatching TransitionNodes
set_option maxRecDepth 32768
set_option maxHeartbeats 0
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff

set_option exponentiation.threshold 2048
theorem cStart (i : Fin 18) : ∀ k : Fin 4,
    (cState i 0 0 k).fst ≤ raw (arc (index18 i)).castSucc k ∧
    raw (arc (index18 i)).castSucc k ≤ (cState i 0 0 k).snd := by
  fin_cases i
  · exact First.cStart 
  · exact Seg1.cStart 
  · exact Seg2.cStart 
  · exact Seg3.cStart 
  · exact Seg4.cStart 
  · exact Seg5.cStart 
  · exact Seg6.cStart 
  · exact Seg7.cStart 
  · exact Seg8.cStart 
  · exact Seg9.cStart 
  · exact Seg10.cStart 
  · exact Seg11.cStart 
  · exact Seg12.cStart 
  · exact Seg13.cStart 
  · exact Seg14.cStart 
  · exact Seg15.cStart 
  · exact Seg16.cStart 
  · exact Seg17.cStart 
theorem vStart (i : Fin 18) : ∀ k : Fin 4,
    (state i 0 0 k).fst ≤ raw (arc (index18 i)).castSucc k-radius (arc (index18 i)).castSucc ∧
    raw (arc (index18 i)).castSucc k+radius (arc (index18 i)).castSucc ≤ (state i 0 0 k).snd := by
  fin_cases i
  · exact First.vStart 
  · exact Seg1.vStart 
  · exact Seg2.vStart 
  · exact Seg3.vStart 
  · exact Seg4.vStart 
  · exact Seg5.vStart 
  · exact Seg6.vStart 
  · exact Seg7.vStart 
  · exact Seg8.vStart 
  · exact Seg9.vStart 
  · exact Seg10.vStart 
  · exact Seg11.vStart 
  · exact Seg12.vStart 
  · exact Seg13.vStart 
  · exact Seg14.vStart 
  · exact Seg15.vStart 
  · exact Seg16.vStart 
  · exact Seg17.vStart 
theorem idStart (i : Fin 18) : ∀ j k : Fin 4,
    (columns i 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
    (if j=k then 1 else 0 : ℚ) ≤ (columns i 0 0 j k).snd := by
  fin_cases i
  · exact First.idStart 
  · exact Seg1.idStart 
  · exact Seg2.idStart 
  · exact Seg3.idStart 
  · exact Seg4.idStart 
  · exact Seg5.idStart 
  · exact Seg6.idStart 
  · exact Seg7.idStart 
  · exact Seg8.idStart 
  · exact Seg9.idStart 
  · exact Seg10.idStart 
  · exact Seg11.idStart 
  · exact Seg12.idStart 
  · exact Seg13.idStart 
  · exact Seg14.idStart 
  · exact Seg15.idStart 
  · exact Seg16.idStart 
  · exact Seg17.idStart 
theorem cLink (i : Fin 18) (s : Fin 7) : ∀ k : Fin 4,
    cState i s.castSucc 3 k=cState i s.succ 0 k := by
  fin_cases i
  · exact First.cLink s
  · exact Seg1.cLink s
  · exact Seg2.cLink s
  · exact Seg3.cLink s
  · exact Seg4.cLink s
  · exact Seg5.cLink s
  · exact Seg6.cLink s
  · exact Seg7.cLink s
  · exact Seg8.cLink s
  · exact Seg9.cLink s
  · exact Seg10.cLink s
  · exact Seg11.cLink s
  · exact Seg12.cLink s
  · exact Seg13.cLink s
  · exact Seg14.cLink s
  · exact Seg15.cLink s
  · exact Seg16.cLink s
  · exact Seg17.cLink s
theorem vLink (i : Fin 18) (s : Fin 7) : ∀ k : Fin 4,
    state i s.castSucc 3 k=state i s.succ 0 k := by
  fin_cases i
  · exact First.vLink s
  · exact Seg1.vLink s
  · exact Seg2.vLink s
  · exact Seg3.vLink s
  · exact Seg4.vLink s
  · exact Seg5.vLink s
  · exact Seg6.vLink s
  · exact Seg7.vLink s
  · exact Seg8.vLink s
  · exact Seg9.vLink s
  · exact Seg10.vLink s
  · exact Seg11.vLink s
  · exact Seg12.vLink s
  · exact Seg13.vLink s
  · exact Seg14.vLink s
  · exact Seg15.vLink s
  · exact Seg16.vLink s
  · exact Seg17.vLink s
theorem dLink (i : Fin 18) (s : Fin 7) : ∀ j k : Fin 4,
    columns i s.castSucc 3 j k=columns i s.succ 0 j k := by
  fin_cases i
  · exact First.dLink s
  · exact Seg1.dLink s
  · exact Seg2.dLink s
  · exact Seg3.dLink s
  · exact Seg4.dLink s
  · exact Seg5.dLink s
  · exact Seg6.dLink s
  · exact Seg7.dLink s
  · exact Seg8.dLink s
  · exact Seg9.dLink s
  · exact Seg10.dLink s
  · exact Seg11.dLink s
  · exact Seg12.dLink s
  · exact Seg13.dLink s
  · exact Seg14.dLink s
  · exact Seg15.dLink s
  · exact Seg16.dLink s
  · exact Seg17.dLink s
theorem cReport (i : Fin 18) : ∀ k : Fin 4,
    MixedReport.central (index18 i) k false ≤ (cState i 7 3 k).fst-raw (arc (index18 i)).succ k ∧
    (cState i 7 3 k).snd-raw (arc (index18 i)).succ k ≤ MixedReport.central (index18 i) k true := by
  fin_cases i
  · exact First.cReport 
  · exact Seg1.cReport 
  · exact Seg2.cReport 
  · exact Seg3.cReport 
  · exact Seg4.cReport 
  · exact Seg5.cReport 
  · exact Seg6.cReport 
  · exact Seg7.cReport 
  · exact Seg8.cReport 
  · exact Seg9.cReport 
  · exact Seg10.cReport 
  · exact Seg11.cReport 
  · exact Seg12.cReport 
  · exact Seg13.cReport 
  · exact Seg14.cReport 
  · exact Seg15.cReport 
  · exact Seg16.cReport 
  · exact Seg17.cReport 
theorem dReport (i : Fin 18) : ∀ k j : Fin 4,
    MixedReport.tangent (index18 i) k j false ≤ (columns i 7 3 j k).fst-rawBlock (arc (index18 i)) k j ∧
    (columns i 7 3 j k).snd-rawBlock (arc (index18 i)) k j ≤ MixedReport.tangent (index18 i) k j true := by
  fin_cases i
  · exact First.dReport 
  · exact Seg1.dReport 
  · exact Seg2.dReport 
  · exact Seg3.dReport 
  · exact Seg4.dReport 
  · exact Seg5.dReport 
  · exact Seg6.dReport 
  · exact Seg7.dReport 
  · exact Seg8.dReport 
  · exact Seg9.dReport 
  · exact Seg10.dReport 
  · exact Seg11.dReport 
  · exact Seg12.dReport 
  · exact Seg13.dReport 
  · exact Seg14.dReport 
  · exact Seg15.dReport 
  · exact Seg16.dReport 
  · exact Seg17.dReport 
theorem transpose_gap (i : Fin 18) :
    (columns i 0 3 0 1).snd + 4/1000 < (columns i 0 3 1 0).fst ∨
    (columns i 0 3 1 0).snd + 4/1000 < (columns i 0 3 0 1).fst := by
  fin_cases i
  · exact First.transpose_gap 
  · exact Seg1.transpose_gap 
  · exact Seg2.transpose_gap 
  · exact Seg3.transpose_gap 
  · exact Seg4.transpose_gap 
  · exact Seg5.transpose_gap 
  · exact Seg6.transpose_gap 
  · exact Seg7.transpose_gap 
  · exact Seg8.transpose_gap 
  · exact Seg9.transpose_gap 
  · exact Seg10.transpose_gap 
  · exact Seg11.transpose_gap 
  · exact Seg12.transpose_gap 
  · exact Seg13.transpose_gap 
  · exact Seg14.transpose_gap 
  · exact Seg15.transpose_gap 
  · exact Seg16.transpose_gap 
  · exact Seg17.transpose_gap 
theorem batch_node_links :
    PhysicalMatching.src (index18 0)=487 ∧ PhysicalMatching.dst (index18 17)=505 ∧
    ∀ i : Fin 17, PhysicalMatching.dst (index18 i.castSucc)=PhysicalMatching.src (index18 i.succ) := by
  decide +kernel
end HopfSpec.Round2mArc
