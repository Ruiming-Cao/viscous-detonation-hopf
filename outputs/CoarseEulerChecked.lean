import CoarseEulerTables
import CoarseEulerStepPart0
import CoarseEulerStepPart1
import CoarseEulerStepPart2
import CoarseEulerStepPart3
import CoarseEulerStepPart4
import CoarseEulerStepPart5
import CoarseEulerStepPart6
import CoarseEulerStepPart7
import CoarseEulerStepPart8
import CoarseEulerStepPart9
import CoarseEulerStepPart10
import CoarseEulerStepPart11
import CoarseEulerStepPart12
import CoarseEulerStepPart13
import CoarseEulerStepPart14
import CoarseEulerStepPart15
import CoarseEulerStepPart16
import CoarseEulerStepPart17
import CoarseEulerStepPart18
import CoarseEulerStepPart19
import CoarseEulerStepPart20
import CoarseEulerStepPart21
import CoarseEulerStepPart22
import CoarseEulerStepPart23
import CoarseEulerStepPart24
import CoarseEulerStepPart25
import CoarseEulerStepPart26
import CoarseEulerStepPart27
import CoarseEulerStepPart28
import CoarseEulerStepPart29
import CoarseEulerStepPart30
import CoarseEulerStepPart31
import CoarseEulerStepPart32
import CoarseEulerStepPart33
import CoarseEulerStepPart34
import CoarseEulerStepPart35
import CoarseEulerStepPart36
import CoarseEulerStepPart37
namespace HopfSpec.CoarseEulerData
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem stepAll (r : Fin 1188) : passAt r=true := by
  have h (b : Fin 38) : allN (fun j => passAt (stepIndex b.val j)) 32=true := by
    fin_cases b
    · exact stepPart0
    · exact stepPart1
    · exact stepPart2
    · exact stepPart3
    · exact stepPart4
    · exact stepPart5
    · exact stepPart6
    · exact stepPart7
    · exact stepPart8
    · exact stepPart9
    · exact stepPart10
    · exact stepPart11
    · exact stepPart12
    · exact stepPart13
    · exact stepPart14
    · exact stepPart15
    · exact stepPart16
    · exact stepPart17
    · exact stepPart18
    · exact stepPart19
    · exact stepPart20
    · exact stepPart21
    · exact stepPart22
    · exact stepPart23
    · exact stepPart24
    · exact stepPart25
    · exact stepPart26
    · exact stepPart27
    · exact stepPart28
    · exact stepPart29
    · exact stepPart30
    · exact stepPart31
    · exact stepPart32
    · exact stepPart33
    · exact stepPart34
    · exact stepPart35
    · exact stepPart36
    · exact stepPart37
  let b : Fin 38 := ⟨r.val/32,by have := r.isLt; omega⟩
  let j : Fin 32 := ⟨r.val%32,Nat.mod_lt _ (by decide)⟩
  have eqn : stepIndex b.val j.val=r := by
    apply Fin.ext
    change (32*(r.val/32)+r.val%32)%1188=r.val
    omega
  have q := at_of_allN (h b) j.isLt
  rw [eqn] at q
  exact q
theorem stepPass_all (r : Rec) : stepPass (steps r) (enter r) (tube r) (leave r)=true := stepAll r
#print axioms stepPass_all
end HopfSpec.CoarseEulerData
