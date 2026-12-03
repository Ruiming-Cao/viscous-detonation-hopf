import LeftArcFirstTrueJump
import LeftArcPhysicalDirections
import BurntQuarterMatrix

noncomputable section
namespace HopfSpec.LeftArc
open LeftArcNodes

/-- Componentwise enclosures for a subsequent absolute-value preconditioner
    bound. Both the scalar rate input and the matrix error are visible. -/
theorem physical_center_jumps {U : NodeEvolution} (flow : NodeFlow baseField U)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    (rate_mem : encloses BurntTightInputs.rateBox (rate leftParam))
    (matrix_error : ∀ v, ‖L (1/4) v-dyadicMatrix.mulVec v‖ ≤ (564/10^15)*‖v‖)
    (i : Fin 352) (j : Fin 4) :
    let x := corrected i.castSucc
    let y := corrected i.succ
    |U (1/4) x j-y j| ≤ |dyadicMatrix.mulVec x j-y j|+
      (564/10^15)*‖x‖+49600*‖x‖^2 := by
  let x := corrected i.castSucc
  let y := corrected i.succ
  have hx : ‖x‖ ≤ 2/10^13 := (center_bounds i.castSucc).2.trans (by norm_num)
  have d := physical_center_directions rate_mem i
  have r := (directional_flow_error flow l0 leq hx d.1 d.2
    (show (1/4:ℝ)∈quarter from ⟨by norm_num,le_rfl⟩)).2
  have a := (norm_le_pi_norm (U (1/4) x-L (1/4) x) j).trans r
  have b := (norm_le_pi_norm (L (1/4) x-dyadicMatrix.mulVec x) j).trans (matrix_error x)
  change |U (1/4) x j-y j| ≤ |dyadicMatrix.mulVec x j-y j|+(564/10^15)*‖x‖+49600*‖x‖^2
  have h := norm_sub_le_norm_sub_add_norm_sub (U (1/4) x j) (L (1/4) x j) (y j)
  have h' := norm_sub_le_norm_sub_add_norm_sub (L (1/4) x j) (dyadicMatrix.mulVec x j) (y j)
  simp only [Pi.sub_apply, Real.norm_eq_abs] at a b h h'
  linarith only [a,b,h,h']

#print axioms physical_center_jumps

/-- The calibrated rate interval is the only external hypothesis. Each
    subinterval starts from its prescribed rational corrected center. -/
theorem batch_from_rate (hr : encloses BurntTightInputs.rateBox (rate leftParam)) :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧
      ‖U (1/4) (corrected 0)-corrected 1‖ ≤ 51/10^43 ∧
      ∀ (i : Fin 352) (j : Fin 4),
        let x := corrected i.castSucc
        let y := corrected i.succ
        |U (1/4) x j-y j| ≤ |dyadicMatrix.mulVec x j-y j|+
          (564/10^15)*‖x‖+49600*‖x‖^2 := by
  obtain ⟨⟨U,flow⟩,_⟩ := signed_node_flows
  obtain ⟨L,l0,leq⟩ := linear_reference
  have m := BurntQuarterMatrix.matrix_error_of_rate hr l0 leq
  exact ⟨U,flow,first_true_jump flow l0 leq m,physical_center_jumps flow l0 leq hr m⟩

#print axioms batch_from_rate
end HopfSpec.LeftArc
