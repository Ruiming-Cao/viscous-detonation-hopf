import MatchingRowCheck
import MatchingRows0
import MatchingRows1
import MatchingRows2
import MatchingRows3
import MatchingRows4
import MatchingRows5
import MatchingRows6
import MatchingRows7

namespace HopfSpec.FrozenMatching
open LeftArc.WeightedBatch
set_option maxRecDepth 32768

theorem all_frozen_rows_pass (q : Row) : rowPass q.val = true := by
  have all (g : Fin 8) (b : Fin 43) (k : Fin 8) :
      rowPass ((344*g.val+8*b.val+k.val)%2708) = true := by
    fin_cases g
    · exact rowGroup0 b k
    · exact rowGroup1 b k
    · exact rowGroup2 b k
    · exact rowGroup3 b k
    · exact rowGroup4 b k
    · exact rowGroup5 b k
    · exact rowGroup6 b k
    · exact rowGroup7 b k
  have h := q.isLt
  have split : (344*(q.val/344)+8*(q.val%344/8)+q.val%8)%2708=q.val := by omega
  rw [←split]
  exact all ⟨q.val/344,by omega⟩ ⟨q.val%344/8,by omega⟩ ⟨q.val%8,by omega⟩

/-- The actual frozen, unmodified rational matrix acts on the 1408 nonzero
    residual coordinates of the physical flow; the maximum runs over 2708 outputs. -/
theorem frozen_first_batch :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧
      ∀ q : Row, |(Matrix.mulVec (fun a b : Row => (entry a b : ℝ)) (embed (jump U))) q| /
        (rowWeight q : ℝ) ≤ 22207/100000 :=
  raw_sharp_first_batch (fun q => rowPass_sound q (all_frozen_rows_pass q))

#print axioms all_frozen_rows_pass
#print axioms frozen_first_batch
end HopfSpec.FrozenMatching
