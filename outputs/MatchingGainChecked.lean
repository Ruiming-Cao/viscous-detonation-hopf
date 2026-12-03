import MatchingGainRows0
import MatchingGainRows1
import MatchingGainRows2
import MatchingGainRows3
import MatchingGainRows4
import MatchingGainRows5
import MatchingGainRows6
import MatchingGainRows7

namespace HopfSpec.FrozenMatching
open LeftArc.WeightedBatch
set_option maxRecDepth 32768

theorem gain_checked (q : Row) : gainPass q.val = true := by
  have all (g : Fin 8) (b : Fin 43) (k : Fin 8) :
      gainPass ((344*g.val+8*b.val+k.val)%2708) = true := by
    fin_cases g
    · exact gainGroup0 b k
    · exact gainGroup1 b k
    · exact gainGroup2 b k
    · exact gainGroup3 b k
    · exact gainGroup4 b k
    · exact gainGroup5 b k
    · exact gainGroup6 b k
    · exact gainGroup7 b k
  have h := q.isLt
  have split : (344*(q.val/344)+8*(q.val%344/8)+q.val%8)%2708=q.val := by omega
  rw [←split]
  exact all ⟨q.val/344,by omega⟩ ⟨q.val%344/8,by omega⟩ ⟨q.val%8,by omega⟩

#print axioms gain_checked
end HopfSpec.FrozenMatching
