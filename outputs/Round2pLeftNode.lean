import Round2pLeftSecant

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame
open FrozenMatching MixedReport

set_option maxRecDepth 32768 in
set_option maxHeartbeats 3000000 in
theorem first_label_distance {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    (v w : RowArray) :
    ‖free b (nodes v 0)-free b (nodes w 0)‖ ≤ (11/10^30)*‖v-w‖ := by
  have wt : (nodeWeight 0 : ℝ) ≤ 55/10^37 := by
    simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using
      (Rat.cast_le (K:=ℝ)).mpr (show nodeWeight 0 ≤ 55/10^37 by decide +kernel)
  have wn : 0≤(nodeWeight 0:ℝ) := (Rat.cast_nonneg.mpr (nodeWeight_pos 0).le)
  have dx : ‖nodes v 0-nodes w 0‖ ≤ (55/10^37)*‖v-w‖ := by
    apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
    intro k
    have e : (nodes v 0-nodes w 0) k=(nodeWeight 0:ℝ)*((v-w) (nodeRow 0 k)) := by
      simp only [nodes,displacement,Pi.add_apply,Pi.sub_apply]; ring
    rw [Real.norm_eq_abs,e,abs_mul,abs_of_nonneg wn]
    exact mul_le_mul wt (norm_le_pi_norm (v-w) _) (abs_nonneg _) (by norm_num)
  rw [← map_sub]
  have pr := free_bounds hm (nodes v 0-nodes w 0)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i; fin_cases i
  · change |free b _ 0| ≤ _
    linarith only [pr.1,dx,norm_nonneg (v-w)]
  · change |free b _ 1| ≤ _
    unfold burntScale at pr
    linarith only [pr.2,dx]

def leftDiffCap : Fin 2 → ℚ := ![25/10^43,36/10^43]

/-- Increment of the nonlinear graph correction, with the linear CSC row removed. -/
def leftCorrectionDiff (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (z y : RowArray) : CutoffPoint :=
  graphRows b X frozenLeft (nodes z 0) - graphRows b X frozenLeft (nodes y 0) -
    frozenLeft (nodes z 0-nodes y 0)

theorem left_correction_diff {b X} (fr : Frame b X) {z y : RowArray}
    (hz : z∈closedBall 0 1) (hy : y∈closedBall 0 1) (i : Fin 2) :
    |leftCorrectionDiff b X z y i| ≤ (leftDiffCap i:ℝ)*‖z-y‖ := by
  let p := free b (nodes z 0)
  let q := free b (nodes y 0)
  have alg : leftCorrectionDiff b X z y = -frozenLeft (trace b X p-trace b X q) := by
    simp only [leftCorrectionDiff,graphRows,map_sub,p,q]; abel
  rw [alg,Pi.neg_apply,abs_neg]
  have e := left_trace_lip fr (first_node_left_labels fr.1.1 hz)
    (first_node_left_labels fr.1.1 hy) i
  refine e.trans ?_
  have bound := first_label_distance fr.1.1 z y
  fin_cases i <;> norm_num [defectCap,testCap,stableSigma,leftDiffCap] <;>
    linarith only [bound,norm_nonneg (z-y)]


#print axioms first_label_distance
#print axioms left_correction_diff
end HopfSpec.LeftFrame
