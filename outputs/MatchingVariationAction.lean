import MatchingTrialBlocks
import MatchingLocalVariation
import LeftArcWeightedBatch

noncomputable section
open scoped BigOperators
set_option maxHeartbeats 3000000
namespace HopfSpec.FrozenMatching
open LeftArc LeftArc.WeightedBatch

abbrev NodeArray := Fin 677 → ProfilePoint
abbrev FirstArcs := Fin 352 → ProfilePoint

def nextIndex (i : Fin 352) : Fin 677 := ⟨i.val+1, by omega⟩

def inFirstBoxes (p : NodeArray) : Prop :=
  ∀ i, ‖p (nodeIndex i)-LeftArcNodes.corrected i.castSucc‖ ≤ (nodeWeight (nodeIndex i) : ℝ)

def unitDirections (h : NodeArray) : Prop := ∀ j, ‖h j‖ ≤ (nodeWeight j : ℝ)

def firstJumps (U : NodeEvolution) (p : NodeArray) : FirstArcs :=
  fun i => U (1/4) (p (nodeIndex i)) - p (nextIndex i)

def trialAction (h : NodeArray) : FirstArcs :=
  fun i => (MatchingTrialBlocks.block i).mulVec (h (nodeIndex i)) - h (nextIndex i)

def firstJacobian (U : NodeEvolution) (p : NodeArray) : NodeArray →L[ℝ] FirstArcs :=
  ContinuousLinearMap.pi fun i =>
    (fderiv ℝ (U (1/4)) (p (nodeIndex i))).comp (ContinuousLinearMap.proj (nodeIndex i) : NodeArray →L[ℝ] ProfilePoint) -
      (ContinuousLinearMap.proj (nextIndex i) : NodeArray →L[ℝ] ProfilePoint)

theorem firstJumps_hasFDerivAt {U : NodeEvolution} (flow : NodeFlow baseField U)
    {p : NodeArray} (hp : inFirstBoxes p) :
    HasFDerivAt (firstJumps U) (firstJacobian U p) p := by
  unfold firstJumps firstJacobian
  apply hasFDerivAt_pi.mpr
  intro i
  exact (((local_dyadic_variation flow i (hp i)).1.comp p
    (hasFDerivAt_apply (nodeIndex i) p)).sub (hasFDerivAt_apply (nextIndex i) p))

/-- Restrict the frozen preconditioner to the 1408 selected columns. -/
def firstTransfer : FirstArcs →L[ℝ] (Row → ℝ) := ContinuousLinearMap.pi fun q =>
  ∑ i : Fin 352, ∑ k : Fin 4, (entry q (sourceRow i k) : ℝ) •
    ((ContinuousLinearMap.proj k : ProfilePoint →L[ℝ] ℝ).comp
      (ContinuousLinearMap.proj i : FirstArcs →L[ℝ] ProfilePoint))

theorem firstTransfer_apply (v : FirstArcs) (q : Row) :
    firstTransfer v q = ∑ i, ∑ k, (entry q (sourceRow i k) : ℝ)*v i k := by
  simp [firstTransfer,ContinuousLinearMap.sum_apply]

theorem firstTransfer_eq (v : FirstArcs) :
    firstTransfer v = Matrix.mulVec (fun a b : Row => (entry a b : ℝ)) (embed v) := by
  funext q
  exact (firstTransfer_apply v q).trans (mulVec_embed (fun a b : Row => (entry a b : ℝ)) v q).symm

def weightedJumps (U : NodeEvolution) (p : NodeArray) : Row → ℝ := firstTransfer (firstJumps U p)

theorem weightedJumps_hasFDerivAt {U : NodeEvolution} (flow : NodeFlow baseField U)
    {p : NodeArray} (hp : inFirstBoxes p) :
    HasFDerivAt (weightedJumps U) (firstTransfer.comp (firstJacobian U p)) p :=
  firstTransfer.hasFDerivAt.comp p (firstJumps_hasFDerivAt flow hp)

theorem first_variation_of_gain {U : NodeEvolution} (flow : NodeFlow baseField U)
    {p : NodeArray} (hp : inFirstBoxes p) {h : NodeArray} (hh : unitDirections h) (q : Row)
    (gain : (∑ i, ∑ k, |(entry q (sourceRow i k) : ℝ)| *(nodeWeight (nodeIndex i) : ℝ)) ≤
      942*(rowWeight q : ℝ)) :
    |fderiv ℝ (weightedJumps U) p h q-firstTransfer (trialAction h) q| /
      (rowWeight q : ℝ) ≤ 673/100000 := by
  let ε : ℝ := 1/140000+564/10^15+8/10^12
  have he : 0 ≤ ε := by norm_num [ε]
  have hw : 0 < (rowWeight q : ℝ) := by exact_mod_cast rowWeight_pos q
  have component (i : Fin 352) (k : Fin 4) :
      |(firstJacobian U p h - trialAction h) i k| ≤ ε*(nodeWeight (nodeIndex i) : ℝ) := by
    change |(_ - h (nextIndex i) k) - (_ - h (nextIndex i) k)| ≤ _
    rw [sub_sub_sub_cancel_right]
    have localBound := ((local_variation flow i (hp i)).2 (h (nodeIndex i))).trans
      (mul_le_mul_of_nonneg_left (hh _) he)
    exact (norm_le_pi_norm (_ - _) k).trans localBound
  simp only [(weightedJumps_hasFDerivAt flow hp).fderiv, ContinuousLinearMap.comp_apply]

  have diff := congrFun (map_sub firstTransfer (firstJacobian U p h) (trialAction h)) q
  simp only [Pi.sub_apply] at diff
  rw [← diff,firstTransfer_apply,div_le_iff₀ hw]
  calc
    _ ≤ ∑ i, ∑ k, |(entry q (sourceRow i k) : ℝ)| *
        (ε*(nodeWeight (nodeIndex i) : ℝ)) := by
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (component i k) (abs_nonneg _)
    _ = ε*(∑ i, ∑ k, |(entry q (sourceRow i k) : ℝ)| *(nodeWeight (nodeIndex i) : ℝ)) := by
      simp only [Finset.mul_sum,mul_left_comm]
    _ ≤ ε*(942*(rowWeight q : ℝ)) := mul_le_mul_of_nonneg_left gain he
    _ ≤ _ := by
      rw [←mul_assoc]
      exact mul_le_mul_of_nonneg_right (by norm_num [ε]) hw.le

#print axioms firstJumps_hasFDerivAt
#print axioms firstTransfer_eq
#print axioms weightedJumps_hasFDerivAt
#print axioms first_variation_of_gain
end HopfSpec.FrozenMatching
