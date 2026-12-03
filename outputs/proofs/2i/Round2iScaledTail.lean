import Round2hPhysicalCaps
import Round2hReuse464

noncomputable section
open scoped BigOperators
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch QuadraticDirect
open private keep cut der208 early_src from Round2hReuse464
open private scaled_rows from Round2hPhysicalCaps
open private expand from Round2hMatching
open private weighted_add in HopfSpec.TransitionMatching.first_416

private theorem cap_nonneg (b : Fin 2) (i : Fin 256) (k : Fin 4) : 0≤errorCap b i k :=
  div_nonneg (Nat.cast_nonneg _) (by positivity : (0:ℝ)≤2^210)

private theorem masked_rows (b : Fin 2) {a : ℝ} (ha : 0≤a) (d : Tail)
    (hb : ∀ i : Fin 256, (48 ≤ i.val) → ∀ k, |d i k|≤a*errorCap b i k) (q : Row) :
    |transfer (keep d) q|/(rowWeight q:ℝ)≤a*((limits[b.val]!:ℝ)/10000) := by
  have hd i k : |keep d i k|≤a*errorCap b i k := by
    rw [cut]
    split
    · change |(0:ℝ)|≤_
      rw [abs_zero]
      exact mul_nonneg ha (cap_nonneg b i k)
    · rename_i h
      exact hb i (by omega) k
  rcases ha.eq_or_lt with h|pos
  · subst a
    have eqz : keep d=0 := by
      ext i k
      exact abs_eq_zero.mp (le_antisymm (by simpa only [zero_mul] using hd i k) (abs_nonneg _))
    simp [eqz]
  · exact scaled_rows b pos (keep d) hd q

def centerCaps208 (A : ℝ) : Prop :=
  ∀ i : Fin 256, (48 ≤ i.val) → ∀ k, |tailJumps endpoint TransitionMatching.archivedCenters i k|≤A*errorCap 0 i k

def derivativeCaps208 (B : ℝ) : Prop :=
  ∀ i : Fin 256, (48 ≤ i.val) → ∀ x, wholeBox i x → ∀ k,
    (∑ j, |matrixError (fderiv ℝ endpoint x) i k j|)*(nodeWeight (src i):ℝ)≤B*errorCap 1 i k

theorem scaled208_center {A : ℝ} (ha : 0≤A) (hc : centerCaps208 A) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ)≤43127/100000+A*(8/10000) := by
  have h : |last208 TransitionMatching.archivedCenters q|/(rowWeight q:ℝ)≤A*(8/10000) := by
    simpa only [last208,Fin.val_zero,frozen_limits.1,Nat.cast_ofNat] using
      masked_rows 0 ha _ hc q
  rw [part464_add_tail]
  exact weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) (actual464.1 q) h

theorem scaled208_derivative {B : ℝ} (hb : 0≤B) (hd : derivativeCaps208 B)
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p) (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103302/10^6+B*(1/10000) := by
  let L := fun i=> fderiv ℝ endpoint (p (src i))
  let d := jacobian L v-trial v
  have bd (i : Fin 256) (hi : 48 ≤ i.val) (k : Fin 4) : |d i k|≤B*errorCap 1 i k := by
    change |(L i (v (src i)) k-v (dst i) k)-((TransitionNodes.block (arc i)).mulVec (v (src i)) k-v (dst i) k)|≤_
    rw [sub_sub_sub_cancel_right,expand]
    simp only [Matrix.mulVec,dotProduct,←Finset.sum_sub_distrib,←sub_mul]
    calc |∑ j, matrixError (L i) i k j*v (src i) j|
            ≤ ∑ j, |matrixError (L i) i k j*v (src i) j| := Finset.abs_sum_le_sum_abs _ _
         _ ≤ ∑ j, |matrixError (L i) i k j| * (nodeWeight (src i):ℝ) := by
           apply Finset.sum_le_sum
           intro j _
           rw [abs_mul]
           exact mul_le_mul_of_nonneg_left ((norm_le_pi_norm (v (src i)) j).trans (hv _)) (abs_nonneg _)
         _ ≤ _ := by rw [←Finset.sum_mul]; exact hd i hi _ (ht i) k
  have tail : |fderiv ℝ last208 p v q-trial208 v q|/(rowWeight q:ℝ)≤B*(1/10000) := by
    rw [(der208 ht).fderiv]
    simp only [trial208,ContinuousLinearMap.comp_apply]
    rw [←Pi.sub_apply,←map_sub,←map_sub]
    rw [transfer_apply]
    have e := masked_rows 1 hb d bd q
    rw [show limits[(1:Fin 2).val]! = (1:ℕ) from frozen_limits.2] at e
    rw [transfer_apply] at e
    simpa only [Nat.cast_one] using e
  have qbox : QuadraticMatching.inBoxes p := by
    intro i
    have e := ht (i.castAdd 208)
    unfold wholeBox at e
    rw [early_src,(QuadraticMatching.archived_on_centers i).1] at e
    exact e
  obtain ⟨a,da⟩ := actual464.2 p hp qbox
  have b := (der208 ht).differentiableAt
  rw [part464_add_tail,(a.hasFDerivAt.add b.hasFDerivAt).fderiv,trial464_add_tail]
  simp only [ContinuousLinearMap.add_apply,Pi.add_apply]
  rw [show fderiv ℝ part464 p v q+fderiv ℝ last208 p v q-
      (QuadraticMatching.prefixTrial v q+trial208 v q)=
      (fderiv ℝ part464 p v q-QuadraticMatching.prefixTrial v q)+(fderiv ℝ last208 p v q-trial208 v q) by abel]
  exact weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) (da v hv q) tail

#print axioms scaled208_center
#print axioms scaled208_derivative
end HopfSpec.PhysicalMatching




