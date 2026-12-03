import TransitionBudget64Rows0
import TransitionBudget64Rows1
import TransitionBudget64Rows2
import TransitionBudget64Rows3
import TransitionBudget64Rows4
import TransitionBudget64Rows5
import TransitionBudget64Rows6
import TransitionBudget64Rows7

namespace HopfSpec.TransitionBudget64
open LeftArc.WeightedBatch
set_option maxRecDepth 32768

theorem budget_checked (q : Row) : rowPass q.val = true := by
  have all (g : Fin 8) (b : Fin 43) (k : Fin 8) :
      rowPass ((344*g.val+8*b.val+k.val)%2708) = true := by
    fin_cases g
    · exact budgetGroup0 b k
    · exact budgetGroup1 b k
    · exact budgetGroup2 b k
    · exact budgetGroup3 b k
    · exact budgetGroup4 b k
    · exact budgetGroup5 b k
    · exact budgetGroup6 b k
    · exact budgetGroup7 b k
  have h := q.isLt
  have split : (344*(q.val/344)+8*(q.val%344/8)+q.val%8)%2708=q.val := by omega
  rw [←split]
  exact all ⟨q.val/344,by omega⟩ ⟨q.val%344/8,by omega⟩ ⟨q.val%8,by omega⟩

#print axioms budget_checked
end HopfSpec.TransitionBudget64


