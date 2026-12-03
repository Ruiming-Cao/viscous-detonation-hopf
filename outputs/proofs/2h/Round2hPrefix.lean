import Round2hMatching
import QuadraticAllQuarters

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch TransitionQuarter
open private weighted_add in HopfSpec.TransitionMatching.first_416

def oldPart (φ : ProfilePoint → ProfilePoint) := TransitionMatching.prefixJumps (fun _ => φ)
def prefixJumps (φ : ProfilePoint → ProfilePoint) (p : NodeArray) := oldPart φ p + weighted φ p
def prefixTrial (v : NodeArray) := TransitionMatching.prefixTrial v + transfer (trial v)
def oldBoxes (p : NodeArray) := inFirstBoxes p ∧ TransitionMatching.inBoxes p

/-- Agreement throughout an open neighborhood is needed to transport the
    derivative of the old matching map, including at an entrance-box face. -/
private theorem near_old {φ : ProfilePoint → ProfilePoint} {U : NodeEvolution} {p : NodeArray}
    (agree : ∀ x, ‖x‖ < quarterEntry → φ x=U endpointTime x) (hp : oldBoxes p) :
    oldPart φ =ᶠ[𝓝 p] TransitionMatching.prefixJumps U := by
  have old : ∀ᶠ z : NodeArray in 𝓝 p, ∀ i : Fin 352, ‖z (nodeIndex i)‖<quarterEntry := by
    apply eventually_all.mpr
    intro i
    have h := left_box_entry i (hp.1 i)
    exact (continuous_apply (nodeIndex i) (π:=fun _ => ProfilePoint)).norm.continuousAt
      (Iio_mem_nhds (h.trans_lt (by norm_num [quarterEntry])))
  have mid : ∀ᶠ z : NodeArray in 𝓝 p, ∀ i : Fin 64, ‖z (TransitionMatching.src i)‖<quarterEntry := by
    apply eventually_all.mpr
    intro i
    let j := TransitionBudget.base (n:=64) (by decide) i
    have sz := TransitionNodes.size102 j (by change i.val<102; omega)
    have e := hp.2 i
    change ‖p (TransitionMatching.src i)-TransitionNodes.center j‖≤(TransitionNodes.radius j:ℝ) at e
    have tri := norm_add_le (p (TransitionMatching.src i)-TransitionNodes.center j) (TransitionNodes.center j)
    rw [sub_add_cancel] at tri
    apply (continuous_apply (TransitionMatching.src i) (π:=fun _ => ProfilePoint)).norm.continuousAt
      (Iio_mem_nhds _)
    unfold quarterEntry
    linarith only [sz,e,tri]
  filter_upwards [old,mid] with z hz hu
  have first : firstJumps (fun _ => φ) z=firstJumps U z := funext fun i =>
    congrArg (fun w => w-z (nextIndex i)) (agree _ (hz i))
  have second : TransitionMatching.jumps (fun _ => φ) z=TransitionMatching.jumps U z :=
    funext fun i => congrArg (fun w => w-z (TransitionMatching.dst i)) (agree _ (hu i))
  simp only [oldPart,TransitionMatching.prefixJumps,FrozenMatching.weightedJumps,
    TransitionMatching.weightedJumps,first,second]

def agreesOnSmallBall (φ : ProfilePoint → ProfilePoint) :=
  ∀ U : NodeEvolution, QuarterFlow U → ∀ x, ‖x‖<quarterEntry → φ x=U endpointTime x

theorem old_bounds {φ : ProfilePoint → ProfilePoint} (same : agreesOnSmallBall φ) :
    (∀ q : Row, |oldPart φ TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 42927/100000) ∧
    ∀ p : NodeArray, oldBoxes p → DifferentiableAt ℝ (oldPart φ) p ∧
      ∀ v : NodeArray, unitDirections v → ∀ q : Row,
        |fderiv ℝ (oldPart φ) p v q-TransitionMatching.prefixTrial v q|/(rowWeight q:ℝ) ≤ 7302/10^6 := by
  obtain ⟨U,_,flow,c,d⟩ := TransitionMatching.first_416
  constructor
  · intro q
    rw [(near_old (same U flow) TransitionMatching.archived_in_boxes).eq_of_nhds]
    exact c q
  · intro p hp
    have h := near_old (same U flow) hp
    obtain ⟨dd,bd⟩ := d p hp.1 hp.2
    exact ⟨(dd.hasFDerivAt.congr_of_eventuallyEq h).differentiableAt,
      fun v hv q => h.fderiv_eq (𝕜:=ℝ) ▸ bd v hv q⟩

theorem prefix_center {φ : ProfilePoint → ProfilePoint} (same : agreesOnSmallBall φ)
    (hc : centerReports φ) (q : Row) :
    |prefixJumps φ TransitionMatching.archivedCenters q|/(rowWeight q:ℝ) ≤ 43007/100000 :=
  (weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) ((old_bounds same).1 q) (center_bound hc q)).trans_eq
    (by norm_num)

theorem prefix_estimates {φ : ProfilePoint → ProfilePoint} (same : agreesOnSmallBall φ)
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (diff : ∀ i, DifferentiableAt ℝ φ (p (src i))) :
    DifferentiableAt ℝ (prefixJumps φ) p ∧
    (derivativeReports φ → ∀ v : NodeArray, unitDirections v → ∀ q : Row,
      |fderiv ℝ (prefixJumps φ) p v q-prefixTrial v q|/(rowWeight q:ℝ) ≤ 7402/10^6) := by
  obtain ⟨d,old⟩ := (old_bounds same).2 p hp
  have tail := (weighted_derivative (fun i => (diff i).hasFDerivAt)).differentiableAt
  have sum := d.hasFDerivAt.add tail.hasFDerivAt
  refine ⟨sum.differentiableAt,fun hj v hv q => ?_⟩
  have id : fderiv ℝ (prefixJumps φ) p v q-prefixTrial v q =
      (fderiv ℝ (oldPart φ) p v q-TransitionMatching.prefixTrial v q)+
      (fderiv ℝ (weighted φ) p v q-transfer (trial v) q) := by
    change fderiv ℝ (fun z => oldPart φ z+weighted φ z) p v q-_ = _
    rw [sum.fderiv]
    simp only [prefixTrial,ContinuousLinearMap.add_apply,Pi.add_apply]
    abel
  rw [id]
  exact (weighted_add (Rat.cast_pos.mpr (rowWeight_pos q)) (old v hv q)
    (derivative_bound hj ht diff v hv q)).trans_eq (by norm_num)

#print axioms old_bounds
#print axioms prefix_center
#print axioms prefix_estimates
end HopfSpec.PhysicalMatching
