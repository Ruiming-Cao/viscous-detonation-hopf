import QuadraticDirectRows0
import QuadraticDirectRows1
import QuadraticDirectRows2
import QuadraticDirectRows3
import QuadraticDirectRows4
import QuadraticDirectRows5
import QuadraticDirectRows6
import QuadraticDirectRows7

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticDirect
open LeftArc.WeightedBatch FrozenMatching
set_option maxRecDepth 32768

theorem checked_all (q : Row) : rowOK q.val=true := by
  have all (g : Fin 8) (b : Fin 43) (k : Fin 8) :
      rowOK ((344*g.val+8*b.val+k.val)%2708)=true := by
    fin_cases g
    · exact checkedGroup0 b k
    · exact checkedGroup1 b k
    · exact checkedGroup2 b k
    · exact checkedGroup3 b k
    · exact checkedGroup4 b k
    · exact checkedGroup5 b k
    · exact checkedGroup6 b k
    · exact checkedGroup7 b k
  have split : (344*(q.val/344)+8*(q.val%344/8)+q.val%8)%2708=q.val := by have := q.isLt; omega
  rw [←split]
  exact all ⟨q.val/344,by have := q.isLt; omega⟩ ⟨q.val%344/8,by omega⟩ ⟨q.val%8,by omega⟩

/-- Estimate 0 is the center and estimate 1 is the direction-dependent derivative error.
    Each direction may assign all 1024 real components independently within its caps. -/
theorem frozen_budget (b : Fin 2) (d : Fin 256 → Fin 4 → ℝ)
    (hd : ∀ i k, |d i k| ≤ (flatCap caps b i k:ℝ)/2^210) (q : Row) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k| / (rowWeight q:ℝ) ≤ (limits[b.val]!:ℝ)/10000 :=
  budget_of_integer_check _ _ q (rowOK_bound q (checked_all q) b) d hd

theorem frozen_limits : limits[0]! = 8 ∧ limits[1]! = 1 := by decide +kernel

theorem frozen_center (d : Fin 256 → Fin 4 → ℝ)
    (hd : ∀ i k, |d i k| ≤ (flatCap caps 0 i k:ℝ)/2^210) (q : Row) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k| / (rowWeight q:ℝ) ≤ 8/10000 := by
  simpa only [Fin.val_zero,frozen_limits.1,Nat.cast_ofNat] using frozen_budget 0 d hd q

theorem frozen_derivative (d : Fin 256 → Fin 4 → ℝ)
    (hd : ∀ i k, |d i k| ≤ (flatCap caps 1 i k:ℝ)/2^210) (q : Row) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k| / (rowWeight q:ℝ) ≤ 1/10000 := by
  simpa only [Fin.val_one,frozen_limits.2,Nat.cast_one] using frozen_budget 1 d hd q

#print axioms checked_all
#print axioms frozen_budget
#print axioms frozen_limits
#print axioms frozen_center
#print axioms frozen_derivative
end HopfSpec.QuadraticDirect
