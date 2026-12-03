import Round2hPhysicalMatching
import QuadraticCombinedBatch

noncomputable section
open Set Filter
open scoped Topology BigOperators
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch TransitionQuarter
open private near_old from Round2hPrefix
open private expand from Round2hMatching
open private compatible from Round2hPhysicalMatching
open private weighted_add in HopfSpec.TransitionMatching.first_416

def part464 := QuadraticMatching.prefixJumps (fun _=>endpoint)

private theorem near464 {U : NodeEvolution} (flow : QuarterFlow U) {p : NodeArray}
    (hp : oldBoxes p) (hq : QuadraticMatching.inBoxes p) :
    part464 =ᶠ[𝓝 p] QuadraticMatching.prefixJumps U := by
  have old := near_old (compatible U flow) hp
  have small : ∀ᶠ z : NodeArray in 𝓝 p, ∀ i : Fin 48, ‖z (QuadraticMatching.src i)‖<quarterEntry := by
    apply eventually_all.mpr
    intro i
    let n := QuadraticBudget.initial i
    have sz := TransitionNodes.size124 n (by change 64+i.val<124; omega)
    have hx := hq i
    change ‖p (QuadraticMatching.src i)-TransitionNodes.center n‖≤(TransitionNodes.radius n:ℝ) at hx
    have tri := norm_add_le (p (QuadraticMatching.src i)-TransitionNodes.center n) (TransitionNodes.center n)
    rw [sub_add_cancel] at tri
    apply (continuous_apply (QuadraticMatching.src i) (π:=fun _=>ProfilePoint)).norm.continuousAt (Iio_mem_nhds _)
    unfold quarterEntry
    linarith only [sz,hx,tri]
  filter_upwards [old,small] with z h hs
  have e : QuadraticMatching.jumps (fun _=>endpoint) z=QuadraticMatching.jumps U z := funext fun i=>
    congrArg (fun w=>w-z (QuadraticMatching.dst i)) (compatible U flow _ (hs i))
  change oldPart endpoint z+QuadraticMatching.transfer (QuadraticMatching.jumps (fun _=>endpoint) z)=_
  rw [h,e]
  rfl

theorem actual464 :
    (∀ q : Row, |part464 TransitionMatching.archivedCenters q|/(rowWeight q:ℝ)≤43127/100000) ∧
    ∀ p : NodeArray, oldBoxes p → QuadraticMatching.inBoxes p →
      DifferentiableAt ℝ part464 p ∧ ∀ v : NodeArray, unitDirections v → ∀ q : Row,
        |fderiv ℝ part464 p v q-QuadraticMatching.prefixTrial v q|/(rowWeight q:ℝ)≤103302/10^6 := by
  obtain ⟨U,_,flow,cb,db⟩ := QuadraticMatching.first_464
  refine ⟨fun q=>(near464 flow TransitionMatching.archived_in_boxes QuadraticMatching.archived_in_boxes).eq_of_nhds ▸ cb q,?_⟩
  intro p hp hq
  obtain ⟨df,b⟩ := db p hp.1 hp.2 hq
  have e := near464 flow hp hq
  exact ⟨(df.hasFDerivAt.congr_of_eventuallyEq e).differentiableAt,
    fun v hv q=>e.fderiv_eq (𝕜:=ℝ) ▸ b v hv q⟩

private def keep : Tail →L[ℝ] Tail := ContinuousLinearMap.pi fun i =>
  if i.val<48 then 0 else (ContinuousLinearMap.proj i : Tail →L[ℝ] ProfilePoint)

def last208 (p : NodeArray) := transfer (keep (tailJumps endpoint p))
def trial208 (v : NodeArray) := transfer (keep (trial v))

private theorem cut (i : Fin 256) (d : Tail) : keep d i=if i.val<48 then 0 else d i := by
  by_cases h : i.val<48 <;> simp [keep,h]

def reports208 : Prop := ∀ i : Fin 256, (48 ≤ i.val) → ∀ k, tailJumps endpoint TransitionMatching.archivedCenters i k∈
  Icc (QuadraticReport.cLo i k:ℝ) (QuadraticReport.cHi i k:ℝ)
def derivatives208 : Prop := ∀ i : Fin 256, (48 ≤ i.val) → ∀ x, wholeBox i x → ∀ k j,
  matrixError (fderiv ℝ endpoint x) i k j∈Icc (QuadraticReport.vLo i k j:ℝ) (QuadraticReport.vHi i k j:ℝ)

theorem last208_center (hc : reports208) (q : Row) :
    |last208 TransitionMatching.archivedCenters q|/(rowWeight q:ℝ)≤8/10000 := by
  rw [last208,transfer_apply]
  apply QuadraticDirect.frozen_center
  intro i k
  rw [cut]
  split
  · change |(0:ℝ)|≤_
    rw [abs_zero]
    exact div_nonneg (Nat.cast_nonneg _) (by positivity : (0:ℝ)≤2^210)
  · rename_i h
    exact QuadraticReport.center_mem_cap i k (hc i (by omega) k)

private theorem mask_derivative {φ : ProfilePoint → ProfilePoint} {p : NodeArray}
    {L : Fin 256 → StateOperator} (h : ∀ i, HasFDerivAt φ (L i) (p (src i))) :
    HasFDerivAt (fun z=>transfer (keep (tailJumps φ z))) ((transfer.comp keep).comp (jacobian L)) p := by
  have d : HasFDerivAt (tailJumps φ) (jacobian L) p := by
    unfold tailJumps jacobian
    apply hasFDerivAt_pi.mpr
    intro i
    exact ((h i).comp p (hasFDerivAt_apply (src i) p)).sub (hasFDerivAt_apply (dst i) p)
  have e := (transfer.comp keep).hasFDerivAt (x:=tailJumps φ p)
  simpa only [Function.comp_def,ContinuousLinearMap.comp_apply] using (e.comp (f:=tailJumps φ) p d)

private theorem der208 {p : NodeArray} (ht : tailBoxes p) :
    HasFDerivAt last208 ((transfer.comp keep).comp (jacobian (fun i=>fderiv ℝ endpoint (p (src i))))) p :=
  mask_derivative (fun i=>(endpoint_regular i (ht i)).hasFDerivAt)

theorem last208_derivative (hj : derivatives208) {p : NodeArray} (hp : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ last208 p v q-trial208 v q|/(rowWeight q:ℝ)≤1/10000 := by
  rw [(der208 hp).fderiv]
  simp only [trial208,ContinuousLinearMap.comp_apply]
  rw [←Pi.sub_apply,←map_sub,←map_sub,transfer_apply]
  apply QuadraticDirect.frozen_derivative
  intro i k
  rw [cut]
  split
  · change |(0:ℝ)|≤_
    rw [abs_zero]
    exact div_nonneg (Nat.cast_nonneg _) (by positivity : (0:ℝ)≤2^210)
  · rename_i h
    let L := fderiv ℝ endpoint (p (src i))
    change |(L (v (src i)) k-v (dst i) k)-((TransitionNodes.block (arc i)).mulVec (v (src i)) k-v (dst i) k)|≤_
    rw [sub_sub_sub_cancel_right]
    have e : L (v (src i)) k - (TransitionNodes.block (arc i)).mulVec (v (src i)) k =
        ∑ j, matrixError L i k j*v (src i) j := by
      rw [expand]
      simp only [matrixError,sub_mul,Finset.sum_sub_distrib,Matrix.mulVec,dotProduct]
    rw [e]
    exact QuadraticReport.variation_mem_cap i k _ _ (hj i (by omega) _ (hp i) k)
      (fun j => (norm_le_pi_norm (v (src i)) j).trans (hv _))


private theorem transfer_split (d : Tail) (q : Row) : transfer d q =
    QuadraticMatching.transfer (fun i : Fin 48=>d (i.castAdd 208)) q+transfer (keep d) q := by
  rw [transfer_apply,QuadraticMatching.transfer_apply,transfer_apply]
  rw [Fin.sum_univ_add (a:=48) (b:=208),Fin.sum_univ_add (a:=48) (b:=208)]
  have head (i : Fin 48) (k : Fin 4) : QuadraticDirect.source (i.castAdd 208) k=QuadraticBudget.source i k := by
    apply Fin.ext
    change 1666+4*i.val+k.val=1410+4*(64+i.val)+k.val
    omega
  have ca (i : Fin 48) : (i.castAdd 208).val<48 := i.isLt
  have na (i : Fin 208) : ¬(i.natAdd 48).val<48 := by change ¬48+i.val<48; omega
  simp only [cut,ca,na,if_true,if_false,Pi.zero_apply,mul_zero,Finset.sum_const_zero,zero_add]
  simp [head,show ∀ i : Fin 48, i.val<48 from fun i=>i.isLt]

private theorem early_src (i : Fin 48) : src (i.castAdd 208)=QuadraticMatching.src i := by
  apply Fin.ext
  change 416+i.val=352+(64+i.val)
  omega
private theorem early_dst (i : Fin 48) : dst (i.castAdd 208)=QuadraticMatching.dst i := by
  apply Fin.ext
  change 417+i.val=352+((64+i.val)+1)
  omega

theorem part464_add_tail : prefixJumps endpoint = fun p=>part464 p+last208 p := by
  funext p q
  change (oldPart endpoint p q+transfer (tailJumps endpoint p) q)=_
  rw [transfer_split]
  change _=oldPart endpoint p q+QuadraticMatching.transfer (QuadraticMatching.jumps (fun _=>endpoint) p) q+_
  have head : (fun i : Fin 48=>tailJumps endpoint p (i.castAdd 208))=QuadraticMatching.jumps (fun _=>endpoint) p := by
    funext i
    change endpoint (p (src (i.castAdd 208)))-p (dst (i.castAdd 208))=_
    rw [early_src,early_dst]; rfl
  rw [head]
  change _=_+transfer (keep (tailJumps endpoint p)) q
  abel

theorem trial464_add_tail (v : NodeArray) (q : Row) :
    prefixTrial v q=QuadraticMatching.prefixTrial v q+trial208 v q := by
  change TransitionMatching.prefixTrial v q+transfer (trial v) q=_
  rw [transfer_split]
  have head : (fun i : Fin 48=>trial v (i.castAdd 208))=QuadraticMatching.trialAction v := by
    funext i
    change (TransitionNodes.block (arc (i.castAdd 208))).mulVec (v (src (i.castAdd 208)))-v (dst (i.castAdd 208))=_
    rw [early_src,early_dst]; rfl
  rw [head]
  change _=(TransitionMatching.prefixTrial v q+QuadraticMatching.transfer (QuadraticMatching.trialAction v) q)+_
  exact (add_assoc ..).symm

theorem reuse464_center (hc : reports208) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ)≤43207/100000 := by
  rw [part464_add_tail]
  exact (weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) (actual464.1 q) (last208_center hc q)).trans_eq (by norm_num)

theorem reuse464_derivative (hj : derivatives208) {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103402/10^6 := by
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
  exact (weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) (da v hv q) (last208_derivative hj ht v hv q)).trans_eq
    (by norm_num)

#print axioms reuse464_center
#print axioms reuse464_derivative
#print axioms actual464
#print axioms last208_center
#print axioms last208_derivative
end HopfSpec.PhysicalMatching




