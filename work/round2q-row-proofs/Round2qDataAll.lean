import Round2qDataRows00
import Round2qDataRows01
import Round2qDataRows02
import Round2qDataRows03
import Round2qDataRows04
import Round2qDataRows05
import Round2qDataRows06
import Round2qDataRows07
import Round2qDataRows08
import Round2qDataRows09
import Round2qDataRows10
import Round2qDataRows11
import Round2qDataRows12
import Round2qDataRows13
import Round2qDataRows14
import Round2qDataRows15
import Round2qDataRows16
import Round2qDataRows17
import Round2qDataRows18
import Round2qDataRows19
import Round2qDataRows20
import Round2qDataRows21
import Round2qDataRows22
import Round2qDataRows23
import Round2qDataRows24
import Round2qDataRows25
import Round2qDataRows26
import Round2qDataRows27
import Round2qDataRows28
import Round2qDataRows29
import Round2qDataRows30
import Round2qDataRows31
import Round2qDataRows32
import Round2qDataRows33
import Round2qDataRows34
import Round2qDataRows35
import Round2qDataRows36
import Round2qDataRows37
import Round2qDataRows38
import Round2qDataRows39
import Round2qDataRows40
import Round2qDataRows41
import Round2qDataRows42
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch
theorem every_row (q : Row) : good q := by
  have table (g : Fin 43) : ∀ t : Fin 64, good (leftGroupRow g t) := by
    fin_cases g
    · exact batch00
    · exact batch01
    · exact batch02
    · exact batch03
    · exact batch04
    · exact batch05
    · exact batch06
    · exact batch07
    · exact batch08
    · exact batch09
    · exact batch10
    · exact batch11
    · exact batch12
    · exact batch13
    · exact batch14
    · exact batch15
    · exact batch16
    · exact batch17
    · exact batch18
    · exact batch19
    · exact batch20
    · exact batch21
    · exact batch22
    · exact batch23
    · exact batch24
    · exact batch25
    · exact batch26
    · exact batch27
    · exact batch28
    · exact batch29
    · exact batch30
    · exact batch31
    · exact batch32
    · exact batch33
    · exact batch34
    · exact batch35
    · exact batch36
    · exact batch37
    · exact batch38
    · exact batch39
    · exact batch40
    · exact batch41
    · exact batch42
  let g : Fin 43 := ⟨q.val/64,by have := q.isLt; omega⟩
  let t : Fin 64 := ⟨q.val%64,Nat.mod_lt _ (by decide)⟩
  have e : leftGroupRow g t = q := Fin.ext (by change (64*(q.val/64)+q.val%64)%2708=q.val; rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])
  exact e ▸ table g t

theorem all_center (H : SegmentEndpoints) (p : NodeArray)
    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)| ≤ 1/10^20)
    (q : Row) : |fourJumpAction (recenteredEndpoints H) p q| < (3/1000 : ℝ) :=
  apply_good H p h q (every_row q)

#print axioms all_center
end HopfSpec.MixedReport.LastRow
