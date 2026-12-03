import Round2iResult

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch QuadraticDirect
open private scaled_rows from Round2hPhysicalCaps
open private early_src from Round2hReuse464
open private expand from Round2hMatching
open private weighted_add in HopfSpec.TransitionMatching.first_416

/-- The first n new quarters, starting at global node 464. -/
def activeArc (n : ℕ) (i : Fin 256) := 48 ≤ i.val ∧ i.val<48+n
instance (n i) : Decidable (activeArc n i) := by unfold activeArc; infer_instance

private def selectArcs (n : ℕ) : Tail →L[ℝ] Tail := ContinuousLinearMap.pi fun i =>
  if activeArc n i then (ContinuousLinearMap.proj i : Tail →L[ℝ] ProfilePoint) else 0

def partialJumps (n : ℕ) (p : NodeArray) :=
  part464 p + transfer (selectArcs n (tailJumps endpoint p))
def partialTrial (n : ℕ) (v : NodeArray) :=
  QuadraticMatching.prefixTrial v + transfer (selectArcs n (trial v))

private theorem selected_budget (b : Fin 2) (n : ℕ) {a : ℝ} (ha : 0<a) (d : Tail)
    (h : ∀ i, activeArc n i → ∀ k, |d i k| ≤ a*errorCap b i k) (q : Row) :
    |transfer (selectArcs n d) q|/(rowWeight q:ℝ) ≤ a*((limits[b.val]!:ℝ)/10000) := by
  apply scaled_rows b ha _ _ q
  intro i k
  by_cases hi : activeArc n i
  · simpa [selectArcs,hi] using h i hi k
  · simp only [selectArcs,ContinuousLinearMap.pi_apply,if_neg hi,ContinuousLinearMap.zero_apply,Pi.zero_apply,abs_zero]
    exact mul_nonneg ha.le (div_nonneg (Nat.cast_nonneg _) (by positivity : (0:ℝ)≤2^210))

theorem partial_center {n} (hc : ∀ i, activeArc n i → centerAt i) (q : Row) :
    |partialJumps n TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 432078/10^6 := by
  have e := selected_budget 0 n (a:=(centerFactor:ℝ)) (by norm_num [centerFactor]) _
    (fun i hi k=>center_cap_of_enclosure (hc i hi k) ⟨(fits_all i k).1,(fits_all i k).2.1⟩) q
  rw [show limits[(0:Fin 2).val]! = (8:ℕ) from frozen_limits.1] at e
  exact (weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) (actual464.1 q) e).trans_eq (by norm_num [centerFactor])

private theorem select_deriv {p : NodeArray} {φ : ProfilePoint → ProfilePoint} {L : Fin 256 → StateOperator}
    (n : ℕ) (h : ∀ i, HasFDerivAt φ (L i) (p (src i))) :
    HasFDerivAt (fun z=>transfer (selectArcs n (tailJumps φ z))) ((transfer.comp (selectArcs n)).comp (jacobian L)) p := by
  have d : HasFDerivAt (tailJumps φ) (jacobian L) p := by
    unfold tailJumps jacobian
    apply hasFDerivAt_pi.mpr
    intro i
    exact ((h i).comp p (hasFDerivAt_apply (src i) p)).sub (hasFDerivAt_apply (dst i) p)
  have e := (transfer.comp (selectArcs n)).hasFDerivAt (x:=tailJumps φ p)
  simpa only [Function.comp_def,ContinuousLinearMap.comp_apply] using e.comp (f:=tailJumps φ) p d

theorem partial_derivative {n} (hd : ∀ i, activeArc n i → derivativeAt i)
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p) (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (partialJumps n) p v q-partialTrial n v q|/(rowWeight q:ℝ) ≤ 103422/10^6 := by
  let L := fun i=>fderiv ℝ endpoint (p (src i))
  let d := jacobian L v-trial v
  have bound (i) (hi : activeArc n i) (k) : |d i k| ≤ (derivativeFactor:ℝ)*errorCap 1 i k := by
    have row := derivative_cap_of_enclosure (hd i hi _ (ht i) k) (fits_all i k).2.2
    change |(L i (v (src i)) k-v (dst i) k)-((TransitionNodes.block (arc i)).mulVec (v (src i)) k-v (dst i) k)| ≤ _
    rw [sub_sub_sub_cancel_right,expand]
    simp only [Matrix.mulVec,dotProduct,←Finset.sum_sub_distrib,←sub_mul]
    calc |∑ j, matrixError (L i) i k j*v (src i) j| ≤ ∑ j, |matrixError (L i) i k j*v (src i) j| :=
            Finset.abs_sum_le_sum_abs _ _
         _ ≤ ∑ j, |matrixError (L i) i k j| * (nodeWeight (src i):ℝ) := by
            apply Finset.sum_le_sum
            intro j _
            rw [abs_mul]
            exact mul_le_mul_of_nonneg_left ((norm_le_pi_norm (v (src i)) j).trans (hv _)) (abs_nonneg _)
         _ ≤ _ := by rw [←Finset.sum_mul]; exact row
  have e := selected_budget 1 n (by norm_num [derivativeFactor] : 0<(derivativeFactor:ℝ)) d bound q
  rw [show limits[(1:Fin 2).val]! = (1:ℕ) from frozen_limits.2] at e
  have qbox : QuadraticMatching.inBoxes p := by
    intro i
    have h := ht (i.castAdd 208)
    unfold wholeBox at h
    rw [early_src,(QuadraticMatching.archived_on_centers i).1] at h
    exact h
  obtain ⟨a,old⟩ := actual464.2 p hp qbox
  have b := select_deriv n (fun i=>(endpoint_regular i (ht i)).hasFDerivAt)
  unfold partialJumps partialTrial
  rw [(a.hasFDerivAt.add b).fderiv]
  simp only [ContinuousLinearMap.add_apply,Pi.add_apply,ContinuousLinearMap.comp_apply]
  have eqn : fderiv ℝ part464 p v q+transfer (selectArcs n (jacobian L v)) q-
      (QuadraticMatching.prefixTrial v q+transfer (selectArcs n (trial v)) q) =
      (fderiv ℝ part464 p v q-QuadraticMatching.prefixTrial v q)+transfer (selectArcs n d) q := by
    simp only [d,map_sub,Pi.sub_apply]
    abel
  rw [eqn]
  exact (weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) (old v hv q) e).trans_eq (by norm_num [derivativeFactor])

#print axioms partial_center
#print axioms partial_derivative
end HopfSpec.MixedReport
