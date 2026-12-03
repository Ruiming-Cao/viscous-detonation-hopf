import Round2hPhysicalMatching

noncomputable section
open scoped BigOperators
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch QuadraticDirect

def errorCap (b : Fin 2) (i : Fin 256) (k : Fin 4) : ℝ :=
  (flatCap caps b i k:ℝ)/2^210

private theorem scaled_rows (b : Fin 2) {A : ℝ} (ha : 0<A) (d : Tail)
    (hd : ∀ i k, |d i k|≤A*errorCap b i k) (q : Row) :
    |transfer d q|/(rowWeight q:ℝ) ≤ A*((limits[b.val]!:ℝ)/10000) := by
  let e : Tail := fun i k => d i k/A
  have he i k : |e i k|≤errorCap b i k := by
    simp only [e,abs_div,abs_of_pos ha,div_le_iff₀ ha]
    exact (hd i k).trans_eq (mul_comm ..)
  have eqd : d=A • e := by ext i k; change d i k=A*(d i k/A); field_simp
  have est := frozen_budget b e he q
  rw [←transfer_apply] at est
  rw [eqd,map_smul,Pi.smul_apply,smul_eq_mul,abs_mul,abs_of_pos ha,mul_div_assoc]
  exact mul_le_mul_of_nonneg_left est ha.le

/-- Directly certify absolute center jumps. Any checked enclosure may be used. -/
theorem center_from_caps {A : ℝ} (ha : 0<A)
    (hd : ∀ i k, |tailJumps endpoint TransitionMatching.archivedCenters i k|≤A*errorCap 0 i k)
    (q : Row) : |weighted endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ A*(8/10000) := by
  simpa only [Fin.val_zero,frozen_limits.1,Nat.cast_ofNat] using scaled_rows 0 ha _ hd q

/-- Only the weighted absolute row sum of the four true column defects is needed.
    This permits a different enclosure or integrator without changing the shooting map. -/
theorem derivative_from_caps {B : ℝ} (hb : 0<B) {p : NodeArray} (hp : tailBoxes p)
    (hd : ∀ i k, (∑ j, |matrixError (fderiv ℝ endpoint (p (src i))) i k j|)*
      (nodeWeight (src i):ℝ)≤B*errorCap 1 i k)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (weighted endpoint) p v q-transfer (trial v) q|/(rowWeight q:ℝ) ≤ B*(1/10000) := by
  let L := fun i => fderiv ℝ endpoint (p (src i))
  let d : Tail := fun i k => ∑ j, matrixError (L i) i k j*v (src i) j
  have bound i k : |d i k|≤B*errorCap 1 i k := by
    calc |d i k| ≤ ∑ j, |matrixError (L i) i k j*v (src i) j| := Finset.abs_sum_le_sum_abs _ _
         _ ≤ ∑ j, |matrixError (L i) i k j| * (nodeWeight (src i):ℝ) := by
           apply Finset.sum_le_sum
           intro j _
           rw [abs_mul]
           exact mul_le_mul_of_nonneg_left ((norm_le_pi_norm (v (src i)) j).trans (hv _)) (abs_nonneg _)
         _ ≤ _ := by rw [←Finset.sum_mul]; exact hd i k
  rw [(weighted_derivative (fun i => (endpoint_regular i (hp i)).hasFDerivAt)).fderiv]
  simp only [ContinuousLinearMap.comp_apply]
  rw [error_action]
  have est := scaled_rows 1 hb d bound q
  simpa only [transfer_apply,Fin.val_one,frozen_limits.2,Nat.cast_one,d,L] using est

#print axioms center_from_caps
#print axioms derivative_from_caps
end HopfSpec.PhysicalMatching
