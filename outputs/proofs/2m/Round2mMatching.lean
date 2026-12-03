import Round2mWeighted

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch Set Metric

abbrev RowArray := Row → ℝ
def nodeRow (i : Fin 677) (k : Fin 4) : Row := ⟨4*i.val+k.val,by omega⟩
def displacement (z : RowArray) : NodeArray := fun i k => (nodeWeight i:ℝ)*z (nodeRow i k)
def nodes (z : RowArray) := TransitionMatching.archivedCenters + displacement z

private theorem size_displacement (z : RowArray) : weightedSize (displacement z) ≤ ‖z‖ := by
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg z)).mpr
  intro i
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg z)).mpr
  intro k
  have h : (nodeWeight i : ℝ) ≠ 0 := ((Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos i)).ne'
  simpa only [displacement,Pi.smul_apply,smul_eq_mul,inv_mul_cancel_left₀ h] using
    (norm_le_pi_norm z (nodeRow i k))

private theorem boxes_of_unit {z : RowArray} (hz : z ∈ closedBall 0 1) :
    oldBoxes (nodes z) ∧ tailBoxes (nodes z) := by
  have b : ‖z‖ ≤ 1 := by simpa only [mem_closedBall,dist_zero_right] using hz
  have d (i : Fin 677) : ‖nodes z i - TransitionMatching.archivedCenters i‖ ≤ (nodeWeight i:ℝ) := by
    have h := node_le_weightedSize (displacement z) i
    calc ‖nodes z i - TransitionMatching.archivedCenters i‖ = ‖displacement z i‖ := by
           simp [nodes]
         _ ≤ weightedSize (displacement z) * (nodeWeight i : ℝ) := h
         _ ≤ _ := by
           have h₁ := (size_displacement z).trans b
           have h₂ : 0 ≤ (nodeWeight i : ℝ) := ((Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos i)).le
           simpa using mul_le_mul_of_nonneg_right h₁ h₂
  refine ⟨⟨fun i => ?_,fun i => ?_⟩,fun i => d _⟩
  · simpa only [show TransitionMatching.archivedCenters (nodeIndex i)=LeftArcNodes.corrected i.castSucc
      from TransitionMatching.archived_old i.castSucc] using d (nodeIndex i)
  · simpa only [(TransitionMatching.archived_on_centers i).1] using d (TransitionMatching.src i)

def scaledJumps (n : ℕ) (z : RowArray) : RowArray :=
  fun q => partialJumps n (nodes z) q / (rowWeight q:ℝ)
def scaledTrial (n : ℕ) (z : RowArray) : RowArray :=
  fun q => partialTrial n (displacement z) q / (rowWeight q:ℝ)

theorem scaled_center {n : ℕ} (hc : ∀ i, activeArc n i → centerAt i) :
    ‖scaledJumps n 0‖ ≤ 432078/10^6 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 432078/10^6)).mpr
  have z : nodes 0 = TransitionMatching.archivedCenters := by ext i k; simp [nodes,displacement]
  intro q
  simpa only [scaledJumps,z,Real.norm_eq_abs,abs_div,
    abs_of_pos ((Rat.cast_pos (K:=ℝ)).mpr (rowWeight_pos q))] using partial_center hc q

theorem scaled_secant {n : ℕ} (hd : ∀ i, activeArc n i → derivativeAt i)
    {x y : RowArray} (hx : x ∈ closedBall 0 1) (hy : y ∈ closedBall 0 1) :
    ‖scaledJumps n y - scaledJumps n x - scaledTrial n (y-x)‖ ≤ (103422/10^6)*‖y-x‖ := by
  have diff : nodes y - nodes x = displacement (y-x) := by
    ext i k; simp [nodes,displacement,mul_sub]
  have eqn : scaledJumps n y - scaledJumps n x - scaledTrial n (y-x) =
      fun q => (partialJumps n (nodes y) q - partialJumps n (nodes x) q -
        partialTrial n (nodes y-nodes x) q) / (rowWeight q:ℝ) := by
    ext q; simp only [diff,scaledJumps,scaledTrial,Pi.sub_apply,sub_div]
  rw [eqn]
  have est := weighted_secant hd (boxes_of_unit hx) (boxes_of_unit hy)
  exact est.trans (mul_le_mul_of_nonneg_left (diff ▸ size_displacement (y-x)) (by norm_num))

theorem step_increment {n : ℕ} (hd : ∀ i, activeArc n i → derivativeAt i)
    {R : RowArray → RowArray} {k : ℝ} {x y : RowArray}
    (hx : x ∈ closedBall 0 1) (hy : y ∈ closedBall 0 1)
    (h : ‖(y-x) - scaledTrial n (y-x) - (R y-R x)‖ ≤ k*‖y-x‖) :
    ‖(y-(scaledJumps n y+R y))-(x-(scaledJumps n x+R x))‖ ≤ (k+103422/10^6)*‖y-x‖ := by
  have eqn : (y-(scaledJumps n y+R y))-(x-(scaledJumps n x+R x)) =
      ((y-x)-scaledTrial n (y-x)-(R y-R x)) -
      (scaledJumps n y-scaledJumps n x-scaledTrial n (y-x)) := by abel
  rw [eqn,add_mul]
  exact (norm_sub_le ..).trans (add_le_add h (scaled_secant hd hx hy))

/-- Explicit remaining budget for the entire preconditioned matching residual
in the original archived node boxes. The remainder must include every omitted row contribution. -/
theorem matching_zero_of_remainder {n : ℕ} (hc : ∀ i, activeArc n i → centerAt i)
    (hd : ∀ i, activeArc n i → derivativeAt i) (R : RowArray → RowArray) {b k : ℝ}
    (hk : 0 ≤ k) (center : ‖R 0‖ ≤ b) (room : b+k ≤ 4645/10000)
    (rest : ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖(y-x) - scaledTrial n (y-x) - (R y-R x)‖ ≤ k*‖y-x‖) :
    ∃! z, z ∈ closedBall (0:RowArray) 1 ∧ scaledJumps n z + R z = 0 := by
  let B := closedBall (0:RowArray) 1
  let T (z : RowArray) := z - (scaledJumps n z + R z)
  let K : NNReal := ⟨k+103422/10^6,by positivity⟩
  have hb := (norm_nonneg _).trans center
  have hK : K < 1 := NNReal.coe_lt_coe.mp (by change k+103422/10^6 < 1; linarith)
  have le (x) (hx : x ∈ B) (y) (hy : y ∈ B) : ‖T y - T x‖ ≤ K*‖y-x‖ :=
    step_increment hd hx hy (rest x hx y hy)
  have zeroBall : (0:RowArray) ∈ B := mem_closedBall_self zero_le_one
  have offset : ‖T 0‖ ≤ 1-(K:ℝ) := by
    have tri := (norm_add_le (scaledJumps n 0) (R 0)).trans (add_le_add (scaled_center hc) center)
    simp only [T,zero_sub,norm_neg]
    change _ ≤ 1-(k+103422/10^6)
    linarith
  have maps (z : B) : T z ∈ B := by
    have small : dist (z:RowArray) 0 ≤ 1 := z.property
    rw [dist_zero_right] at small
    have bound := le 0 zeroBall z z.property
    rw [sub_zero] at bound
    have mul := mul_le_mul_of_nonneg_left small K.coe_nonneg
    rw [mul_one] at mul
    have tri := norm_add_le (T z-T 0) (T 0)
    rw [sub_add_cancel] at tri
    change dist _ 0 ≤ 1
    rw [dist_zero_right]
    linarith
  let S (z : B) : B := ⟨T z,maps z⟩
  letI : Nonempty B := ⟨⟨0,zeroBall⟩⟩
  letI : CompleteSpace B := (show IsClosed B from isClosed_closedBall).completeSpace_coe
  have ct : ContractingWith K S := ⟨hK,LipschitzWith.of_dist_le_mul fun x y => by
    change dist (T x.val) (T y.val) ≤ (K:ℝ)*dist x.val y.val
    simpa only [dist_eq_norm] using le y.val y.property x.val x.property⟩
  have eq_zero (z : RowArray) : T z = z ↔ scaledJumps n z + R z = 0 := by simp [T]
  let z := ct.fixedPoint
  refine ⟨z.val,⟨z.property,(eq_zero _).mp (congrArg Subtype.val ct.fixedPoint_isFixedPt)⟩,?_⟩
  intro y hy
  have fixed : Function.IsFixedPt S ⟨y,hy.1⟩ := Subtype.ext ((eq_zero y).mpr hy.2)
  exact congrArg Subtype.val (ct.fixedPoint_unique fixed)

#print axioms matching_zero_of_remainder
end HopfSpec.MixedReport
