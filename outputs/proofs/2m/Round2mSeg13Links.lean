import Round2mArcData
import Round2jChain

namespace HopfSpec.Round2mArc.Seg13
open Round2jChain PhysicalMatching TransitionNodes
set_option maxRecDepth 32768
set_option maxHeartbeats 0
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff

theorem cStart : ∀ k : Fin 4,
    (cState (13:Fin 18) 0 0 k).fst ≤ raw (arc (index18 (13:Fin 18))).castSucc k ∧
    raw (arc (index18 (13:Fin 18))).castSucc k ≤ (cState (13:Fin 18) 0 0 k).snd := by
  decide +kernel
theorem vStart : ∀ k : Fin 4,
    (state (13:Fin 18) 0 0 k).fst ≤ raw (arc (index18 (13:Fin 18))).castSucc k-radius (arc (index18 (13:Fin 18))).castSucc ∧
    raw (arc (index18 (13:Fin 18))).castSucc k+radius (arc (index18 (13:Fin 18))).castSucc ≤ (state (13:Fin 18) 0 0 k).snd := by
  decide +kernel
theorem idStart : ∀ j k : Fin 4,
    (columns (13:Fin 18) 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
    (if j=k then 1 else 0 : ℚ) ≤ (columns (13:Fin 18) 0 0 j k).snd := by
  decide +kernel
theorem cLink (s : Fin 7) : ∀ k : Fin 4,
    cState (13:Fin 18) s.castSucc 3 k=cState (13:Fin 18) s.succ 0 k := by
  fin_cases s <;> decide +kernel
theorem vLink (s : Fin 7) : ∀ k : Fin 4,
    state (13:Fin 18) s.castSucc 3 k=state (13:Fin 18) s.succ 0 k := by
  fin_cases s <;> decide +kernel
theorem dLink (s : Fin 7) : ∀ j k : Fin 4,
    columns (13:Fin 18) s.castSucc 3 j k=columns (13:Fin 18) s.succ 0 j k := by
  fin_cases s <;> decide +kernel
theorem cReport : ∀ k : Fin 4,
    MixedReport.central (index18 (13:Fin 18)) k false ≤ (cState (13:Fin 18) 7 3 k).fst-raw (arc (index18 (13:Fin 18))).succ k ∧
    (cState (13:Fin 18) 7 3 k).snd-raw (arc (index18 (13:Fin 18))).succ k ≤ MixedReport.central (index18 (13:Fin 18)) k true := by
  decide +kernel
theorem dReport : ∀ k j : Fin 4,
    MixedReport.tangent (index18 (13:Fin 18)) k j false ≤ (columns (13:Fin 18) 7 3 j k).fst-rawBlock (arc (index18 (13:Fin 18))) k j ∧
    (columns (13:Fin 18) 7 3 j k).snd-rawBlock (arc (index18 (13:Fin 18))) k j ≤ MixedReport.tangent (index18 (13:Fin 18)) k j true := by
  decide +kernel
theorem transpose_gap :
    (columns (13:Fin 18) 0 3 0 1).snd + 4/1000 < (columns (13:Fin 18) 0 3 1 0).fst ∨
    (columns (13:Fin 18) 0 3 1 0).snd + 4/1000 < (columns (13:Fin 18) 0 3 0 1).fst := by
  decide +kernel
end HopfSpec.Round2mArc.Seg13
