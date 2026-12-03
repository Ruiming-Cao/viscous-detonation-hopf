import Round2lArcData
import Round2jChain

namespace HopfSpec.Round2lArc.Seg11
open Round2jChain PhysicalMatching TransitionNodes
set_option maxRecDepth 32768
set_option maxHeartbeats 0
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff

theorem cStart : ∀ k : Fin 4,
    (cState (11:Fin 12) 0 0 k).fst ≤ raw (arc (index12 (11:Fin 12))).castSucc k ∧
    raw (arc (index12 (11:Fin 12))).castSucc k ≤ (cState (11:Fin 12) 0 0 k).snd := by
  decide +kernel
theorem vStart : ∀ k : Fin 4,
    (state (11:Fin 12) 0 0 k).fst ≤ raw (arc (index12 (11:Fin 12))).castSucc k-radius (arc (index12 (11:Fin 12))).castSucc ∧
    raw (arc (index12 (11:Fin 12))).castSucc k+radius (arc (index12 (11:Fin 12))).castSucc ≤ (state (11:Fin 12) 0 0 k).snd := by
  decide +kernel
theorem idStart : ∀ j k : Fin 4,
    (columns (11:Fin 12) 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
    (if j=k then 1 else 0 : ℚ) ≤ (columns (11:Fin 12) 0 0 j k).snd := by
  decide +kernel
theorem cLink (s : Fin 7) : ∀ k : Fin 4,
    cState (11:Fin 12) s.castSucc 3 k=cState (11:Fin 12) s.succ 0 k := by
  fin_cases s <;> decide +kernel
theorem vLink (s : Fin 7) : ∀ k : Fin 4,
    state (11:Fin 12) s.castSucc 3 k=state (11:Fin 12) s.succ 0 k := by
  fin_cases s <;> decide +kernel
theorem dLink (s : Fin 7) : ∀ j k : Fin 4,
    columns (11:Fin 12) s.castSucc 3 j k=columns (11:Fin 12) s.succ 0 j k := by
  fin_cases s <;> decide +kernel
theorem cReport : ∀ k : Fin 4,
    MixedReport.central (index12 (11:Fin 12)) k false ≤ (cState (11:Fin 12) 7 3 k).fst-raw (arc (index12 (11:Fin 12))).succ k ∧
    (cState (11:Fin 12) 7 3 k).snd-raw (arc (index12 (11:Fin 12))).succ k ≤ MixedReport.central (index12 (11:Fin 12)) k true := by
  decide +kernel
theorem dReport : ∀ k j : Fin 4,
    MixedReport.tangent (index12 (11:Fin 12)) k j false ≤ (columns (11:Fin 12) 7 3 j k).fst-rawBlock (arc (index12 (11:Fin 12))) k j ∧
    (columns (11:Fin 12) 7 3 j k).snd-rawBlock (arc (index12 (11:Fin 12))) k j ≤ MixedReport.tangent (index12 (11:Fin 12)) k j true := by
  decide +kernel
theorem transpose_gap :
    (columns (11:Fin 12) 0 3 0 1).snd + 4/1000 < (columns (11:Fin 12) 0 3 1 0).fst ∨
    (columns (11:Fin 12) 0 3 1 0).snd + 4/1000 < (columns (11:Fin 12) 0 3 0 1).fst := by
  decide +kernel
end HopfSpec.Round2lArc.Seg11
