import Round2kArcData
import Round2jChain

namespace HopfSpec.Round2kArc
open Round2jChain PhysicalMatching TransitionNodes
set_option maxRecDepth 32768
set_option maxHeartbeats 0
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff

theorem cStart (i : Fin 7) : ∀ k : Fin 4,
    (cState i 0 0 k).fst ≤ raw (arc (index7 i)).castSucc k ∧
    raw (arc (index7 i)).castSucc k ≤ (cState i 0 0 k).snd := by
  fin_cases i <;> decide +kernel
theorem vStart (i : Fin 7) : ∀ k : Fin 4,
    (state i 0 0 k).fst ≤ raw (arc (index7 i)).castSucc k-radius (arc (index7 i)).castSucc ∧
    raw (arc (index7 i)).castSucc k+radius (arc (index7 i)).castSucc ≤ (state i 0 0 k).snd := by
  fin_cases i <;> decide +kernel
theorem idStart (i : Fin 7) : ∀ j k : Fin 4,
    (columns i 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
    (if j=k then 1 else 0 : ℚ) ≤ (columns i 0 0 j k).snd := by
  fin_cases i <;> decide +kernel
theorem cLink (i : Fin 7) (s : Fin 7) : ∀ k : Fin 4,
    cState i s.castSucc 3 k=cState i s.succ 0 k := by
  fin_cases i <;> fin_cases s <;> decide +kernel
theorem vLink (i : Fin 7) (s : Fin 7) : ∀ k : Fin 4,
    state i s.castSucc 3 k=state i s.succ 0 k := by
  fin_cases i <;> fin_cases s <;> decide +kernel
theorem dLink (i : Fin 7) (s : Fin 7) : ∀ j k : Fin 4,
    columns i s.castSucc 3 j k=columns i s.succ 0 j k := by
  fin_cases i <;> fin_cases s <;> decide +kernel
theorem cReport (i : Fin 7) : ∀ k : Fin 4,
    MixedReport.central (index7 i) k false ≤ (cState i 7 3 k).fst-raw (arc (index7 i)).succ k ∧
    (cState i 7 3 k).snd-raw (arc (index7 i)).succ k ≤ MixedReport.central (index7 i) k true := by
  fin_cases i <;> decide +kernel
theorem dReport (i : Fin 7) : ∀ k j : Fin 4,
    MixedReport.tangent (index7 i) k j false ≤ (columns i 7 3 j k).fst-rawBlock (arc (index7 i)) k j ∧
    (columns i 7 3 j k).snd-rawBlock (arc (index7 i)) k j ≤ MixedReport.tangent (index7 i) k j true := by
  fin_cases i <;> decide +kernel
theorem transpose_gap (i : Fin 7) :
    (columns i 0 3 0 1).snd + 4/1000 < (columns i 0 3 1 0).fst ∨
    (columns i 0 3 1 0).snd + 4/1000 < (columns i 0 3 0 1).fst := by
  fin_cases i <;> decide +kernel
end HopfSpec.Round2kArc
