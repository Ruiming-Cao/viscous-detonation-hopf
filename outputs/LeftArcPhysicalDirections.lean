import BurntTightInputs
import LeftArcDirections

noncomputable section
namespace HopfSpec.LeftArcNodes
open BurntTightInputs

private def middle (i j : Fin 4) : ℚ := (directionalNumerator i j:ℚ)/10000

private theorem box_edges (i j : Fin 4) :
    middle i j - 1/4000 ≤ (jacBox rateBox i j).fst ∧
    (jacBox rateBox i j).snd ≤ middle i j + 1/4000 := by
  fin_cases i <;> fin_cases j <;> decide +kernel

theorem physical_directional_entries (hK : encloses rateBox (rate leftParam)) (i j : Fin 4) :
    |burntJacobian leftParam i j-directionalMatrix i j| ≤ 1/4000 := by
  have lo := (Rat.cast_le (K:=ℝ)).mpr (box_edges i j).1
  have hi := (Rat.cast_le (K:=ℝ)).mpr (box_edges i j).2
  push_cast at lo hi
  have link : (middle i j:ℝ)=directionalMatrix i j := by simp [middle,directionalMatrix]
  rw [link] at lo hi
  obtain ⟨a,b⟩ := jacobian_ok hK i j
  exact abs_le.mpr ⟨by linarith only [a,lo],by linarith only [b,hi]⟩

theorem physical_directional_defect (hK : encloses rateBox (rate leftParam)) (x : ProfilePoint) :
    ‖baseMatrix x-directionalMatrix.mulVec x‖≤1/1000*‖x‖ := by
  change ‖fderiv ℝ (profileField leftParam) burntPoint x-directionalMatrix.mulVec x‖≤_
  rw [burntJacobian_derivative]
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro i
  have row (j : Fin 4) : |(burntJacobian leftParam i j-directionalMatrix i j)*x j| ≤
       (1/4000)*‖x‖ := by
    rw [abs_mul]
    exact mul_le_mul (physical_directional_entries hK i j) (norm_le_pi_norm x j)
      (abs_nonneg _) (by norm_num)
  change |∑ j, burntJacobian leftParam i j*x j - ∑ j, directionalMatrix i j*x j|≤_
  rw [←Finset.sum_sub_distrib]
  simp only [←sub_mul]
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    ((Finset.sum_le_sum (fun j _ => row j)).trans (by simp [Fin.sum_univ_four]; ring_nf; rfl))

theorem physical_center_directions (hK : encloses rateBox (rate leftParam)) (i : Fin 352) :
    let c := corrected i.castSucc
    ‖baseMatrix c‖≤‖c‖ ∧ ‖baseMatrix (baseMatrix c)‖≤‖c‖/2 := by
  let c := corrected i.castSucc
  let v := directionalMatrix.mulVec c
  obtain ⟨one,two⟩ := all_center_directions i
  change ‖v‖≤43/100*‖c‖ at one
  change ‖directionalMatrix.mulVec v‖≤19/100*‖c‖ at two
  have gap : ‖baseMatrix c-v‖ ≤ 1/1000*‖c‖ := physical_directional_defect hK c
  have first := norm_add_le (baseMatrix c-v) v
  rw [sub_add_cancel] at first
  have bound := (baseMatrix.le_opNorm (baseMatrix c-v)).trans
    (mul_le_mul baseMatrix_bound gap (norm_nonneg _) (by norm_num))
  rw [map_sub] at bound
  have mid := (physical_directional_defect hK v).trans
    (mul_le_mul_of_nonneg_left one (by norm_num : (0:ℝ)≤1/1000))
  have step := norm_add_le (baseMatrix v - directionalMatrix.mulVec v) (directionalMatrix.mulVec v)
  have final := norm_add_le (baseMatrix (baseMatrix c)-baseMatrix v) (baseMatrix v)
  rw [sub_add_cancel] at step final
  exact ⟨by linarith only [first,gap,one,norm_nonneg c],
    by linarith only [bound,mid,step,final,two,norm_nonneg c]⟩

#print axioms physical_directional_entries
#print axioms physical_directional_defect
#print axioms physical_center_directions
end HopfSpec.LeftArcNodes
