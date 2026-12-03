import Round2nFirstLinks
import Round2nSeg1Links
namespace HopfSpec.Round2nArc
open Round2jChain PhysicalMatching TransitionNodes
set_option maxRecDepth 32768
set_option maxHeartbeats 0
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff

set_option exponentiation.threshold 2048
theorem cStart (i : Fin 2) : ∀ k : Fin 4,
    (cState i 0 0 k).fst ≤ raw (arc (index2 i)).castSucc k ∧
    raw (arc (index2 i)).castSucc k ≤ (cState i 0 0 k).snd := by
  fin_cases i
  · exact First.cStart 
  · exact Seg1.cStart 
theorem vStart (i : Fin 2) : ∀ k : Fin 4,
    (state i 0 0 k).fst ≤ raw (arc (index2 i)).castSucc k-radius (arc (index2 i)).castSucc ∧
    raw (arc (index2 i)).castSucc k+radius (arc (index2 i)).castSucc ≤ (state i 0 0 k).snd := by
  fin_cases i
  · exact First.vStart 
  · exact Seg1.vStart 
theorem idStart (i : Fin 2) : ∀ j k : Fin 4,
    (columns i 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
    (if j=k then 1 else 0 : ℚ) ≤ (columns i 0 0 j k).snd := by
  fin_cases i
  · exact First.idStart 
  · exact Seg1.idStart 
theorem cLink (i : Fin 2) (s : Fin 7) : ∀ k : Fin 4,
    cState i s.castSucc 3 k=cState i s.succ 0 k := by
  fin_cases i
  · exact First.cLink s
  · exact Seg1.cLink s
theorem vLink (i : Fin 2) (s : Fin 7) : ∀ k : Fin 4,
    state i s.castSucc 3 k=state i s.succ 0 k := by
  fin_cases i
  · exact First.vLink s
  · exact Seg1.vLink s
theorem dLink (i : Fin 2) (s : Fin 7) : ∀ j k : Fin 4,
    columns i s.castSucc 3 j k=columns i s.succ 0 j k := by
  fin_cases i
  · exact First.dLink s
  · exact Seg1.dLink s
theorem cReport (i : Fin 2) : ∀ k : Fin 4,
    MixedReport.central (index2 i) k false ≤ (cState i 7 3 k).fst-raw (arc (index2 i)).succ k ∧
    (cState i 7 3 k).snd-raw (arc (index2 i)).succ k ≤ MixedReport.central (index2 i) k true := by
  fin_cases i
  · exact First.cReport 
  · exact Seg1.cReport 
theorem dReport (i : Fin 2) : ∀ k j : Fin 4,
    MixedReport.tangent (index2 i) k j false ≤ (columns i 7 3 j k).fst-rawBlock (arc (index2 i)) k j ∧
    (columns i 7 3 j k).snd-rawBlock (arc (index2 i)) k j ≤ MixedReport.tangent (index2 i) k j true := by
  fin_cases i
  · exact First.dReport 
  · exact Seg1.dReport 
theorem transpose_gap (i : Fin 2) :
    (columns i 0 3 0 1).snd + 4/1000 < (columns i 0 3 1 0).fst ∨
    (columns i 0 3 1 0).snd + 4/1000 < (columns i 0 3 0 1).fst := by
  fin_cases i
  · exact First.transpose_gap 
  · exact Seg1.transpose_gap 
theorem batch_node_links :
    PhysicalMatching.src (index2 0)=505 ∧ PhysicalMatching.dst (index2 1)=507 ∧
    ∀ i : Fin 1, PhysicalMatching.dst (index2 i.castSucc)=PhysicalMatching.src (index2 i.succ) := by
  decide +kernel
end HopfSpec.Round2nArc
