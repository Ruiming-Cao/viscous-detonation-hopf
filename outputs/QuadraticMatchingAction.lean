import QuadraticPhysicalEndpoint
import QuadraticBudgetResult
import MatchingVariationAction

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticMatching
open FrozenMatching LeftArc.WeightedBatch QuadraticBudget TransitionQuarter TransitionNodes

abbrev Arcs := Fin 48 → ProfilePoint
def segment (i : Fin 48) : Fin 324 := QuadraticBudget.localArc i
def src (i : Fin 48) : Fin 677 := QuadraticBudget.entrance i
def dst (i : Fin 48) : Fin 677 := globalNode (terminal i)

def onCenters (p : NodeArray) : Prop := ∀ i : Fin 48,
  p (src i) = center (initial i) ∧ p (dst i) = center (terminal i)

def inBoxes (p : NodeArray) : Prop := ∀ i : Fin 48,
  ‖p (src i)-center (initial i)‖ ≤ (nodeWeight (src i) : ℝ)

def jumps (U : NodeEvolution) (p : NodeArray) : Arcs :=
  fun i => U (1/4) (p (src i))-p (dst i)

def centerJumps (U : NodeEvolution) : Arcs :=
  fun i => U (1/4) (center (initial i))-center (terminal i)

def trialAction (h : NodeArray) : Arcs :=
  fun i => (block (segment i)).mulVec (h (src i))-h (dst i)

def jacobian (U : NodeEvolution) (p : NodeArray) : NodeArray →L[ℝ] Arcs :=
  ContinuousLinearMap.pi fun i =>
    (fderiv ℝ (U (1/4)) (p (src i))).comp
      (ContinuousLinearMap.proj (src i) : NodeArray →L[ℝ] ProfilePoint) -
      (ContinuousLinearMap.proj (dst i) : NodeArray →L[ℝ] ProfilePoint)

def transfer : Arcs →L[ℝ] (Row → ℝ) := ContinuousLinearMap.pi fun q =>
  ∑ i : Fin 48, ∑ k : Fin 4, (entry q (QuadraticBudget.source i k) : ℝ) •
    ((ContinuousLinearMap.proj k : ProfilePoint →L[ℝ] ℝ).comp
      (ContinuousLinearMap.proj i : Arcs →L[ℝ] ProfilePoint))

theorem transfer_apply (v : Arcs) (q : Row) :
    transfer v q = ∑ i : Fin 48, ∑ k : Fin 4,
      (entry q (QuadraticBudget.source i k) : ℝ)*v i k := by
  simp [transfer,ContinuousLinearMap.sum_apply]

def weightedJumps (U : NodeEvolution) (p : NodeArray) : Row → ℝ := transfer (jumps U p)

theorem centers_in_boxes {c : NodeArray} (hc : onCenters c) : inBoxes c := by
  intro i
  rw [(hc i).1,sub_self,norm_zero]
  exact ((Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos _)).le

theorem center_sum {U : NodeEvolution} (flow : QuarterFlow U) (q : Row) :
    |transfer (centerJumps U) q|/(rowWeight q : ℝ) ≤ 2/1000 := by
  rw [transfer_apply]
  apply QuadraticBudget.center_sum_le
  intro i k
  exact QuadraticFlow.corrected_jump flow (segment i) (by change 64+i.val<146; omega) k

theorem center_bound {U : NodeEvolution} (flow : QuarterFlow U) {c : NodeArray}
    (hc : onCenters c) (q : Row) :
    |weightedJumps U c q|/(rowWeight q : ℝ) ≤ 2/1000 := by
  have eqn : jumps U c=centerJumps U := by
    funext i
    simp only [jumps,centerJumps,(hc i).1,(hc i).2]
  simpa only [weightedJumps,eqn] using center_sum flow q

theorem jumps_derivative {U : NodeEvolution} (flow : QuarterFlow U) {p : NodeArray}
    (hp : inBoxes p) : HasFDerivAt (jumps U) (jacobian U p) p := by
  apply hasFDerivAt_pi.mpr
  intro i
  have localReg := ((actual_segments flow (segment i) (by change 64+i.val<146; omega)).2 _ (hp i)).1
  exact (localReg.comp p (hasFDerivAt_apply (src i) p)).sub (hasFDerivAt_apply (dst i) p)

theorem weighted_derivative {U : NodeEvolution} (flow : QuarterFlow U) {p : NodeArray}
    (hp : inBoxes p) : HasFDerivAt (weightedJumps U) (transfer.comp (jacobian U p)) p :=
  transfer.hasFDerivAt.comp p (jumps_derivative flow hp)

private theorem error_envelope (i : Fin 48) :
    localError (segment i) ≤ 138000000000*(nodeWeight (src i) : ℝ)+9/10^12 := by
  have sz := QuadraticBudget.center_size i
  have wp := (Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos (src i))
  change ‖center (segment i).castSucc‖ ≤ 1000001*(nodeWeight (src i):ℝ) at sz
  change 119280*(23/20*‖center (segment i).castSucc‖+71*(nodeWeight (src i):ℝ))+
      46*‖center (segment i).castSucc‖+9/10^12 ≤ _
  linarith only [sz,wp]

theorem derivative_bound {U : NodeEvolution} (flow : QuarterFlow U) {p : NodeArray}
    (hp : inBoxes p) :
    HasFDerivAt (weightedJumps U) (transfer.comp (jacobian U p)) p ∧
      ∀ h : NodeArray, unitDirections h → ∀ q : Row,
        |fderiv ℝ (weightedJumps U) p h q-transfer (trialAction h) q|/(rowWeight q:ℝ)
          ≤ 96/1000 := by
  refine ⟨weighted_derivative flow hp,?_⟩
  intro h hh q
  rw [(weighted_derivative flow hp).fderiv]
  simp only [ContinuousLinearMap.comp_apply]
  have dif := congrFun (map_sub transfer (jacobian U p h) (trialAction h)) q
  simp only [Pi.sub_apply] at dif
  rw [←dif,transfer_apply]
  apply QuadraticBudget.derivative_sum_le
  intro i k
  change |(_-h (dst i) k)-(_-h (dst i) k)| ≤ _
  rw [sub_sub_sub_cancel_right]
  have loc := ((actual_segments flow (segment i) (by change 64+i.val<146; omega)).2 _ (hp i)).2 (h (src i))
  have en := error_envelope i
  have wp := (Rat.cast_pos (K:=ℝ)).mpr (nodeWeight_pos (src i))
  exact (norm_le_pi_norm (_-_) k).trans (loc.trans
    (mul_le_mul en (hh _) (norm_nonneg _) (by positivity)))

#print axioms transfer_apply
#print axioms centers_in_boxes
#print axioms center_sum
#print axioms center_bound
#print axioms jumps_derivative
#print axioms weighted_derivative
#print axioms derivative_bound
end HopfSpec.QuadraticMatching
