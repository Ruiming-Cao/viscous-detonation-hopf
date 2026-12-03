import QuadraticToZeroResult
import TransitionCombinedBatch

noncomputable section
open scoped BigOperators Topology
open Set
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch

abbrev Tail := Fin 256 → ProfilePoint
abbrev endpointTime : ℝ := 1/4
abbrev src := QuadraticReport.node
def dst (i : Fin 256) : Fin 677 := ⟨417+i.val,by omega⟩
def arc (i : Fin 256) : Fin 324 := ⟨64+i.val,by omega⟩
def axis (j : Fin 4) : ProfilePoint := fun k => if j=k then 1 else 0

def wholeBox (i : Fin 256) (x : ProfilePoint) : Prop :=
  ‖x-TransitionMatching.archivedCenters (src i)‖ ≤ (nodeWeight (src i):ℝ)
def tailBoxes (p : NodeArray) := ∀ i, wholeBox i (p (src i))

def tailJumps (φ : ProfilePoint → ProfilePoint) (p : NodeArray) : Tail :=
  fun i => φ (p (src i))-p (dst i)
def trial (v : NodeArray) : Tail := fun i =>
  (TransitionNodes.block (arc i)).mulVec (v (src i))-v (dst i)
def matrixError (L : ProfilePoint →L[ℝ] ProfilePoint) (i : Fin 256) (k j : Fin 4) : ℝ :=
  L (axis j) k - TransitionNodes.block (arc i) k j

def transfer : Tail →L[ℝ] (Row → ℝ) := ContinuousLinearMap.pi fun q =>
  ∑ i : Fin 256, ∑ k : Fin 4, (entry q (QuadraticDirect.source i k):ℝ) •
    ((ContinuousLinearMap.proj k : ProfilePoint →L[ℝ] ℝ).comp
      (ContinuousLinearMap.proj i : Tail →L[ℝ] ProfilePoint))
theorem transfer_apply (a : Tail) (q : Row) :
    transfer a q = ∑ i, ∑ k, (entry q (QuadraticDirect.source i k):ℝ)*a i k := by
  simp [transfer,ContinuousLinearMap.sum_apply]

def jacobian (L : Fin 256 → ProfilePoint →L[ℝ] ProfilePoint) : NodeArray →L[ℝ] Tail :=
  ContinuousLinearMap.pi fun i =>
    (L i).comp (ContinuousLinearMap.proj (src i) : NodeArray →L[ℝ] ProfilePoint) -
    (ContinuousLinearMap.proj (dst i) : NodeArray →L[ℝ] ProfilePoint)

def weighted (φ : ProfilePoint → ProfilePoint) (p : NodeArray) := transfer (tailJumps φ p)

theorem weighted_derivative {φ : ProfilePoint → ProfilePoint} {p : NodeArray}
    {L : Fin 256 → ProfilePoint →L[ℝ] ProfilePoint}
    (hL : ∀ i, HasFDerivAt φ (L i) (p (src i))) :
    HasFDerivAt (weighted φ) (transfer.comp (jacobian L)) p := by
  apply transfer.hasFDerivAt.comp p
  unfold tailJumps jacobian
  apply hasFDerivAt_pi.mpr
  intro i
  exact ((hL i).comp p (hasFDerivAt_apply (src i) p)).sub (hasFDerivAt_apply (dst i) p)

private theorem expand (L : ProfilePoint →L[ℝ] ProfilePoint) (v : ProfilePoint) (k : Fin 4) :
    L v k = ∑ j, L (axis j) k * v j := by
  have hv : v=∑ j, v j • axis j := by
    ext l
    simp [axis,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,ite_mul,mul_ite]
  calc
    L v k = L (∑ j, v j • axis j) k := congrArg (fun w => L w k) hv
    _ = _ := by simp [map_sum,Finset.sum_apply,mul_comm]

theorem error_action (L : Fin 256 → ProfilePoint →L[ℝ] ProfilePoint) (v : NodeArray) (q : Row) :
    transfer (jacobian L v) q-transfer (trial v) q =
      ∑ i, ∑ k, (entry q (QuadraticDirect.source i k):ℝ)*
        (∑ j, matrixError (L i) i k j*v (src i) j) := by
  rw [← Pi.sub_apply,← map_sub,transfer_apply]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro k _
  congr 1
  change (L i (v (src i)) k - v (dst i) k) -
    ((TransitionNodes.block (arc i)).mulVec (v (src i)) k - v (dst i) k) = _
  rw [sub_sub_sub_cancel_right,expand]
  simp only [matrixError,sub_mul,Finset.sum_sub_distrib,Matrix.mulVec,dotProduct]

def centerReports (φ : ProfilePoint → ProfilePoint) : Prop :=
  ∀ i k, tailJumps φ TransitionMatching.archivedCenters i k ∈
    Icc (QuadraticReport.cLo i k:ℝ) (QuadraticReport.cHi i k:ℝ)
def derivativeReports (φ : ProfilePoint → ProfilePoint) : Prop :=
  ∀ i x, wholeBox i x → ∀ k j, matrixError (fderiv ℝ φ x) i k j ∈
    Icc (QuadraticReport.vLo i k j:ℝ) (QuadraticReport.vHi i k j:ℝ)

theorem center_bound {φ : ProfilePoint → ProfilePoint} (hc : centerReports φ) (q : Row) :
    |weighted φ TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 8/10000 := by
  rw [weighted,transfer_apply]
  exact QuadraticDirect.frozen_center _ (fun i k => QuadraticReport.center_mem_cap i k (hc i k)) q

theorem derivative_bound {φ : ProfilePoint → ProfilePoint} (hj : derivativeReports φ)
    {p : NodeArray} (hp : tailBoxes p)
    (diff : ∀ i, DifferentiableAt ℝ φ (p (src i))) (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (weighted φ) p v q-transfer (trial v) q|/(rowWeight q:ℝ) ≤ 1/10000 := by
  rw [(weighted_derivative (fun i => (diff i).hasFDerivAt)).fderiv]
  simp only [ContinuousLinearMap.comp_apply]
  rw [error_action]
  apply QuadraticDirect.frozen_derivative
  intro i k
  exact QuadraticReport.variation_mem_cap i k _ _ (hj i _ (hp i) k)
    (fun j => (norm_le_pi_norm (v (src i)) j).trans (hv _))

#print axioms weighted_derivative
#print axioms error_action
#print axioms center_bound
#print axioms derivative_bound
end HopfSpec.PhysicalMatching
