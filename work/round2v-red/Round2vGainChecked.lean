import Round2vGainPart0
import Round2vGainPart1
import Round2vGainPart2
import Round2vGainPart3
import Round2vGainPart4
import Round2vGainPart5
import Round2vGainPart6
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch LastRow
theorem gain_bound (q : Row) : gainQ q ≤ 2631754 := by
  have table (g : Fin 43) : ∀ t : Fin 64, gainQ (leftGroupRow g t) ≤ 2631754 := by
    fin_cases g
    · exact gainBatch00
    · exact gainBatch01
    · exact gainBatch02
    · exact gainBatch03
    · exact gainBatch04
    · exact gainBatch05
    · exact gainBatch06
    · exact gainBatch07
    · exact gainBatch08
    · exact gainBatch09
    · exact gainBatch10
    · exact gainBatch11
    · exact gainBatch12
    · exact gainBatch13
    · exact gainBatch14
    · exact gainBatch15
    · exact gainBatch16
    · exact gainBatch17
    · exact gainBatch18
    · exact gainBatch19
    · exact gainBatch20
    · exact gainBatch21
    · exact gainBatch22
    · exact gainBatch23
    · exact gainBatch24
    · exact gainBatch25
    · exact gainBatch26
    · exact gainBatch27
    · exact gainBatch28
    · exact gainBatch29
    · exact gainBatch30
    · exact gainBatch31
    · exact gainBatch32
    · exact gainBatch33
    · exact gainBatch34
    · exact gainBatch35
    · exact gainBatch36
    · exact gainBatch37
    · exact gainBatch38
    · exact gainBatch39
    · exact gainBatch40
    · exact gainBatch41
    · exact gainBatch42
  let g : Fin 43 := ⟨q.val/64,by have := q.isLt; omega⟩
  let t : Fin 64 := ⟨q.val%64,Nat.mod_lt _ (by decide)⟩
  have e : leftGroupRow g t = q := Fin.ext (by change (64*(q.val/64)+q.val%64)%2708=q.val; rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])
  exact e ▸ table g t
end HopfSpec.MixedReport.FourGain
