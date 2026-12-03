import Round2vGenericSecant
import Round2vSecondSecants
import Round2vGainEstimate

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow
open TransitionNodes MixedReport PhysicalMatching LeftArc.WeightedBatch

def ThresholdAxisLip (l : Fin 4) : Prop :=
  ∀ u v : ProfilePoint,
    ‖u-center (tailNode 1)‖≤(radius (tailNode 1):ℝ) →
    ‖v-center (tailNode 1)‖≤(radius (tailNode 1):ℝ) →
    ‖fderiv ℝ (physicalEndpoints (fourArc 1)) u (axis l)-
      fderiv ℝ (physicalEndpoints (fourArc 1)) v (axis l)‖ ≤300000*‖u-v‖

private theorem radius_one : (1/10^10:ℚ)≤TransitionNodes.radius (tailNode 1) ∧
    TransitionNodes.radius (tailNode 1)≤101/10^12 := by decide +kernel

theorem threshold_coordinate {x : ProfilePoint}
    (hx : ‖x-center (tailNode 1)‖≤(radius (tailNode 1):ℝ))
    (k l : Fin 4) (lip : ThresholdAxisLip l) :
    |fderiv ℝ (physicalEndpoints (fourArc 1)) x (axis l) k-finalBlock 1 k l|≤604/10^7 := by
  let s:=axisSecant 1 l (1/10^10)
  let v:=fderiv ℝ (physicalEndpoints (fourArc 1)) x (axis l)
  have lo := (Rat.cast_le (K:=ℝ)).mpr radius_one.1
  have hi := (Rat.cast_le (K:=ℝ)).mpr radius_one.2
  push_cast at lo hi
  have full:=endpoint_axis_secant 1 l hx (by norm_num : (0:ℝ)≤300000) lip (by norm_num : (0:ℝ)<1/10^10) lo
  have ev : |v k-s k|≤300000*(1/10^10+(radius (tailNode 1):ℝ)) := (norm_le_pi_norm (v-s) k).trans full
  have sec:=Cold.second_secants k l
  dsimp only at sec
  rw [Cold.center_input] at sec
  have es : |s k-finalBlock 1 k l|≤102/10^11 := by
    simpa only [s,axisSecant,Pi.smul_apply,smul_eq_mul,Pi.sub_apply,div_eq_inv_mul] using sec
  have tr:=abs_add_le (v k-s k) (s k-finalBlock 1 k l)
  rw [sub_add_sub_cancel] at tr
  change |v k-finalBlock 1 k l|≤_
  linarith only [tr,ev,es,hi]

theorem threshold_entries_of_lip (z : RowArray) (hz : z∈closedBall 0 1) (k l : Fin 4)
    (lip : ThresholdAxisLip l) : |FourGain.entryError z 1 k l|≤8/10^5 := by
  have idx : globalNode (tailNode 1)=(fourArc 1).castSucc := rfl
  have hx:=node_in_entrance hz (fourArc 1).castSucc
  rw [←idx,TransitionMatching.archived_new] at hx
  have b:=threshold_coordinate (x:=nodes z (fourArc 1).castSucc) (by simpa only [←idx] using hx) k l lip
  exact b.trans (by norm_num)

#print axioms threshold_coordinate
#print axioms threshold_entries_of_lip
end HopfSpec.VolumeFlow
