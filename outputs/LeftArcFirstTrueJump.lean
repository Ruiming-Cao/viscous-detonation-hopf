import LeftArcDyadicJump
import LeftArcQuadraticJump

noncomputable section
namespace HopfSpec.LeftArc
open LeftArcNodes

/-- End-to-end local bound at the most tightly weighted node. The matrix
    enclosure remains an explicit input for the quadrature certificate. -/
theorem first_true_jump {U : NodeEvolution} (flow : NodeFlow baseField U)
    {L : ℝ → StateOperator} (l0 : L 0 = ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    (matrix_error : ∀ v, ‖L (1/4) v-dyadicMatrix.mulVec v‖ ≤ (564/10^15)*‖v‖) :
    ‖U (1/4) (corrected 0)-corrected 1‖ ≤ 51/10^43 := by
  let x := corrected 0
  let y := corrected 1
  have hx : ‖x‖ ≤ 9/10^30 := first_corrected_size
  have q := quadratic_flow_error flow l0 leq (hx.trans (by norm_num))
    (show (1/4:ℝ)∈quarter from ⟨by norm_num,le_rfl⟩)
  have a := norm_sub_le_norm_sub_add_norm_sub (U (1/4) x) (L (1/4) x) y
  have b := norm_sub_le_norm_sub_add_norm_sub (L (1/4) x) (dyadicMatrix.mulVec x) y
  have c : ‖dyadicMatrix.mulVec x-y‖ ≤ 12/10^45 := first_dyadic_jump
  have x2 := mul_le_mul hx hx (norm_nonneg x) (by norm_num)
  change ‖U (1/4) x-y‖ ≤ _
  nlinarith only [q,a,b,c,matrix_error x,hx,x2]

#print axioms first_true_jump
end HopfSpec.LeftArc
