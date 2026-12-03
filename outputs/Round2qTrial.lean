import Round2pPhysical

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch LeftFrame Metric
open scoped BigOperators

/-- The four frozen CSC source blocks, indexed relative to global segment 352. -/
def finalBlock (j : Fin 4) := TransitionNodes.block ⟨320+j.val,by omega⟩

private def finalTransfer (a : Fin 4 → ProfilePoint) (q : Row) : ℝ :=
  (∑ j : Fin 4, ∑ k : Fin 4, (entry q (segmentRow (fourArc j) k):ℝ)*a j k)/(rowWeight q:ℝ)

def fourTrial (d : RowArray) : RowArray := finalTransfer fun j =>
  (finalBlock j).mulVec (displacement d (fourArc j).castSucc) - displacement d (fourArc j).succ

/-- Identity minus the normalized frozen linearization with all boundary and jump rows. -/
def fullTrialDefect (d : RowArray) : RowArray :=
  d - scaledTrial 208 d - scaledBoundaryTrial d -
      frozenMap (injectLeft (frozenLeft (displacement d 0))) - fourTrial d

/-- Only endpoint-map increments remain. The successor-node increments cancel exactly. -/
def fourBlockError (H : SegmentEndpoints) (x y : RowArray) : RowArray := finalTransfer fun j =>
  H (fourArc j) (nodes y (fourArc j).castSucc) -
    H (fourArc j) (nodes x (fourArc j).castSucc) -
    (finalBlock j).mulVec (displacement (y-x) (fourArc j).castSucc)

private theorem nodes_diff (x y : RowArray) (i : Fin 677) :
    nodes y i - nodes x i = displacement (y-x) i := by
  ext k
  simp [nodes,displacement,Pi.sub_apply,Pi.add_apply,mul_sub]

theorem four_increment_sub_trial (H : SegmentEndpoints) (x y : RowArray) :
    fourJumpAction H (nodes y) - fourJumpAction H (nodes x) - fourTrial (y-x) =
      fourBlockError H x y := by
  funext q
  simp only [Pi.sub_apply,fourJumpAction,fourTrial,fourBlockError,finalTransfer]
  rw [←sub_div,←sub_div]
  apply congrArg (fun a : ℝ => a / (rowWeight q : ℝ))
  rw [←Finset.sum_sub_distrib,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl; intro j _
  rw [←Finset.sum_sub_distrib,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl; intro k _
  rw [←mul_sub,←mul_sub]
  apply congrArg (fun u : ℝ => (entry q (segmentRow (fourArc j) k):ℝ)*u)
  have d := congrFun (nodes_diff x y (fourArc j).succ) k
  simp only [Pi.sub_apply] at d
  linarith only [d]

theorem final_step_identity (H : SegmentEndpoints) (x y : RowArray) :
    (y-x)-scaledTrial 208 (y-x)-scaledBoundaryTrial (y-x)-
      frozenMap (injectLeft (frozenLeft (nodes y 0-nodes x 0)))-
      (fourJumpAction H (nodes y)-fourJumpAction H (nodes x)) =
    fullTrialDefect (y-x) - fourBlockError H x y := by
  rw [nodes_diff,fullTrialDefect,←four_increment_sub_trial]; abel

theorem final_step_bound (H : SegmentEndpoints) {a b : ℝ}
    (frozen : ∀ d, ‖fullTrialDefect d‖ ≤ a*‖d‖)
    (flow : ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖fourBlockError H x y‖ ≤ b*‖y-x‖)
    {x y : RowArray} (hx : x∈closedBall 0 1) (hy : y∈closedBall 0 1) :
    ‖(y-x)-scaledTrial 208 (y-x)-scaledBoundaryTrial (y-x)-
      frozenMap (injectLeft (frozenLeft (nodes y 0-nodes x 0)))-
      (fourJumpAction H (nodes y)-fourJumpAction H (nodes x))‖ ≤ (a+b)*‖y-x‖ := by
  rw [final_step_identity,add_mul]
  exact (norm_sub_le ..).trans (add_le_add (frozen _) (flow x hx y hy))

#print axioms four_increment_sub_trial
#print axioms final_step_identity
#print axioms final_step_bound
end HopfSpec.MixedReport
