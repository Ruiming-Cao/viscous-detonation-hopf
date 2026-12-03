import Round2vArcPart0
import Round2vArcPart1
import Round2vArcPart2
import Round2vArcPart3
import Round2vArcPart4
import Round2vArcPart5
import Round2vArcPart6
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch LastRow
theorem arc_bound (q : Row) : arcGood q := by
  have table (g : Fin 43) : ∀ t : Fin 64, arcGood (leftGroupRow g t) := by
    fin_cases g
    · exact arcGainBatch00
    · exact arcGainBatch01
    · exact arcGainBatch02
    · exact arcGainBatch03
    · exact arcGainBatch04
    · exact arcGainBatch05
    · exact arcGainBatch06
    · exact arcGainBatch07
    · exact arcGainBatch08
    · exact arcGainBatch09
    · exact arcGainBatch10
    · exact arcGainBatch11
    · exact arcGainBatch12
    · exact arcGainBatch13
    · exact arcGainBatch14
    · exact arcGainBatch15
    · exact arcGainBatch16
    · exact arcGainBatch17
    · exact arcGainBatch18
    · exact arcGainBatch19
    · exact arcGainBatch20
    · exact arcGainBatch21
    · exact arcGainBatch22
    · exact arcGainBatch23
    · exact arcGainBatch24
    · exact arcGainBatch25
    · exact arcGainBatch26
    · exact arcGainBatch27
    · exact arcGainBatch28
    · exact arcGainBatch29
    · exact arcGainBatch30
    · exact arcGainBatch31
    · exact arcGainBatch32
    · exact arcGainBatch33
    · exact arcGainBatch34
    · exact arcGainBatch35
    · exact arcGainBatch36
    · exact arcGainBatch37
    · exact arcGainBatch38
    · exact arcGainBatch39
    · exact arcGainBatch40
    · exact arcGainBatch41
    · exact arcGainBatch42
  let g : Fin 43 := ⟨q.val/64,by have := q.isLt; omega⟩
  let t : Fin 64 := ⟨q.val%64,Nat.mod_lt _ (by decide)⟩
  have e : leftGroupRow g t = q := Fin.ext (by change (64*(q.val/64)+q.val%64)%2708=q.val; rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])
  exact e ▸ table g t
end HopfSpec.MixedReport.FourGain
