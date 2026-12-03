import TailArc665Data
import Round2jChain

namespace HopfSpec.TailArc665
open Round2hTaylor PhysicalMatching TransitionNodes
set_option maxRecDepth 32768
set_option maxHeartbeats 0
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff
def arcIdx : Fin 256 := 249

theorem cInlet (s : Fin 8) : inlet (cTable s 0)=cState s 0 := by
  apply funext
  fin_cases s <;> decide +kernel

theorem inlet_state (s : Fin 16) : inlet (table s 0)=state s 0 := by
  apply funext
  fin_cases s <;> decide +kernel

theorem inlet_columns (s : Fin 16) (j : Fin 4) : inlet (dir s 0 j)=columns s 0 j := by
  apply funext
  fin_cases s <;> revert j <;> decide +kernel
theorem cTube (s : Fin 8) : tubeCheck physical (cTable s 0) (cTable s 1) (1/32)=true := by
  fin_cases s <;> decide +kernel
theorem cEnd (s : Fin 8) : endCheck (cTable s 0) (cTable s 1) (cState s 3) 17=true := by
  fin_cases s <;> decide +kernel
theorem strict (s : Fin 16) :
    strictJetCheck (table s 0) (table s 1) (dir s 0) (dir s 1)=true := by
  fin_cases s <;> decide +kernel
theorem end_state (s : Fin 16) : endCheck (table s 0) (table s 1) (state s 3) 7=true := by
  fin_cases s <;> decide +kernel
theorem end_columns (s : Fin 16) : ∀ j : Fin 4,
    endCheck (dir s 0 j) (dir s 1 j) (columns s 3 j) 7=true := by
  fin_cases s <;> decide +kernel
theorem cStart : ∀ k : Fin 4,
    (cState 0 0 k).fst ≤ raw (arc arcIdx).castSucc k ∧
    raw (arc arcIdx).castSucc k ≤ (cState 0 0 k).snd := by
  decide +kernel
theorem vStart : ∀ k : Fin 4,
    (state 0 0 k).fst ≤ raw (arc arcIdx).castSucc k-radius (arc arcIdx).castSucc ∧
    raw (arc arcIdx).castSucc k+radius (arc arcIdx).castSucc ≤ (state 0 0 k).snd := by
  decide +kernel
theorem idStart : ∀ j k : Fin 4,
    (columns 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
    (if j=k then 1 else 0 : ℚ) ≤ (columns 0 0 j k).snd := by
  decide +kernel
theorem cLink (s : Fin 7) : ∀ k : Fin 4,
    cState s.castSucc 3 k=cState s.succ 0 k := by
  fin_cases s <;> decide +kernel
theorem vLink (s : Fin 15) : ∀ k : Fin 4,
    state s.castSucc 3 k=state s.succ 0 k := by
  fin_cases s <;> decide +kernel
theorem dLink (s : Fin 15) : ∀ j k : Fin 4,
    columns s.castSucc 3 j k=columns s.succ 0 j k := by
  fin_cases s <;> decide +kernel
theorem cReport : ∀ k : Fin 4,
    MixedReport.central arcIdx k false ≤ (cState 7 3 k).fst-raw (arc arcIdx).succ k ∧
    (cState 7 3 k).snd-raw (arc arcIdx).succ k ≤ MixedReport.central arcIdx k true := by
  decide +kernel
theorem dReport : ∀ k j : Fin 4,
    MixedReport.tangent arcIdx k j false ≤ (columns 15 3 j k).fst-rawBlock (arc arcIdx) k j ∧
    (columns 15 3 j k).snd-rawBlock (arc arcIdx) k j ≤ MixedReport.tangent arcIdx k j true := by
  decide +kernel
end HopfSpec.TailArc665
