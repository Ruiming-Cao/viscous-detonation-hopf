import Round2mMatching
import LeftLabelBudget

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric FrozenMatching LeftFrame

private theorem slow_projection {b : SaddleBlocks} (hm : b.matrix = burntJacobian leftParam)
    (v : ProfilePoint) : burntScale * |free b v 1| ≤ (9/5)*‖v‖ := by
  have e := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M 2 3) hm
  change b.m=(zndVolume 0)^2/diffusivity at e
  norm_num [diffusivity] at e
  have m : 5/4 ≤ b.m := by
    nlinarith only [e,burntVolume_certified.1,sq_nonneg (zndVolume 0-1/4)]
  have H := burnt_block_bounds LeftFrame.base_mem hm
  have gap : 1 ≤ b.rp-b.rn := by linarith only [H.fuelMinus.2,b.rp_pos]
  have gp : 0 < b.rp-b.rn := by linarith only [gap]
  have num1 : b.m ≤ b.m*(b.rp-b.rn) := by
    nlinarith only [mul_le_mul_of_nonneg_left gap b.m_pos.le]
  have num2 : -b.rn ≤ (4/5)*b.m*(b.rp-b.rn) := by
    nlinarith only [mul_le_mul_of_nonneg_right m gp.le,b.rp_pos]
  have scalar (a : ℝ) (j : Fin 4) : |a*v j| ≤ |a| * ‖v‖ := by
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (norm_le_pi_norm v j) (abs_nonneg a)
  have s := scalar b.m 3
  have t := scalar b.rn 2
  rw [abs_of_pos b.m_pos] at s
  rw [abs_of_neg b.rn_neg] at t
  have num : |b.m*v 3-b.rn*v 2| ≤ (9/5)*‖v‖*(b.m*(b.rp-b.rn)) := by
    nlinarith only [abs_sub (b.m*v 3) (b.rn*v 2),s,t,
      mul_le_mul_of_nonneg_right num1 (norm_nonneg v),
      mul_le_mul_of_nonneg_right num2 (norm_nonneg v)]
  change burntScale*|(b.m*v 3-b.rn*v 2)/(burntScale*b.m*(b.rp-b.rn))|≤_
  have denPos := mul_pos (mul_pos burntScale_pos b.m_pos) gp
  rw [abs_div,abs_of_pos denPos,←mul_div_assoc,div_le_iff₀ denPos]
  nlinarith only [mul_le_mul_of_nonneg_left num burntScale_pos.le]

open private pair den in LeftArcNodes.corrected

/-- Every admissible first node projects into the domain of the left tail certificate. -/
theorem first_node_left_labels {b : SaddleBlocks} (hm : b.matrix = burntJacobian leftParam)
    {z : RowArray} (hz : z ∈ closedBall 0 1) : free b (nodes z 0) ∈ enlargedLabels b := by
  let c (j : Fin 4) : ℚ := ((pair 0).2 j : ℚ)/(den : ℚ)
  have data : ∀ j, |c j-cutQ j|+nodeWeight 0 ≤ 55/10^37 := by decide +kernel
  have zn : ‖z‖ ≤ 1 := by simpa only [mem_closedBall,dist_zero_right] using hz
  have cen : TransitionMatching.archivedCenters 0 = LeftArcNodes.corrected 0 :=
    TransitionMatching.archived_old 0
  have dist : ‖nodes z 0-archive‖ ≤ 55/10^37 := by
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 55/10^37)).2
    intro j
    have eqn : nodes z 0 j = (c j : ℝ) + (nodeWeight 0 : ℝ)*z (nodeRow 0 j) := by
      simp only [nodes,Pi.add_apply,cen,displacement,c,Rat.cast_div,Rat.cast_intCast]
      rfl
    have w := (Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos 0)
    have r : |(nodeWeight 0 : ℝ)*z (nodeRow 0 j)| ≤ (nodeWeight 0 : ℝ) := by
      rw [abs_mul,abs_of_pos w]
      simpa using mul_le_mul_of_nonneg_left ((norm_le_pi_norm z (nodeRow 0 j)).trans zn) w.le
    have bound := (Rat.cast_le (K:=ℝ)).mpr (data j)
    push_cast at bound
    change |nodes z 0 j-(cutQ j:ℝ)| ≤ _
    rw [eqn,add_sub_right_comm]
    exact (abs_add_le _ _).trans ((add_le_add_left r _).trans bound)
  have f := (free_bounds hm (nodes z 0-archive)).1
  have s := slow_projection hm (nodes z 0-archive)
  rw [map_sub] at f s
  simp only [Pi.sub_apply] at f s
  unfold burntScale at s
  constructor
  · linarith only [f,dist]
  · linarith only [s,dist]

#print axioms first_node_left_labels
end HopfSpec.MixedReport
