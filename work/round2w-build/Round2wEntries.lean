import Round2wFullBounds
import Round2wAxisLip
import Round2wFirstSound
import Round2vColdEntries

noncomputable section
open Set Metric
namespace HopfSpec.MixedReport.FourGain
open VolumeFlow PhysicalMatching TransitionNodes LeftArc.WeightedBatch
open private box_node from Round2vColdEntries
open private radius_one from Round2vThreshold

private theorem actual_shift : Warm.ShiftBound := by
  intro x hx w
  exact (Warm.shifted_bound hx w).trans (mul_le_mul_of_nonneg_right (by norm_num) (norm_nonneg _))

private theorem actual_jac : Warm.JacobianLip := by
  intro x hx y hy w
  exact (Warm.jacobian_diff hx hy w).trans
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (by norm_num) (norm_nonneg _)) (norm_nonneg _))

theorem closed_second_entries_sharp (z : RowArray) (hz : z∈closedBall 0 1) (k l : Fin 4) :
    |entryError z 1 k l| ≤25/10^6 := by
  let d : ℝ := 1/10^10
  let x:=nodes z (fourArc 1).castSucc
  let s:=axisSecant 1 l d
  let v:=fderiv ℝ (physicalEndpoints (fourArc 1)) x (axis l)
  have lo := (Rat.cast_le (K:=ℝ)).mpr radius_one.1
  have hi := (Rat.cast_le (K:=ℝ)).mpr radius_one.2
  push_cast at lo hi
  have full := endpoint_axis_secant 1 l (box_node hz 1) (by norm_num : (0:ℝ)≤121500)
    (fun _ _ hx hy => Warm.endpoint_axis_lipschitz actual_shift actual_jac 1 l hx hy)
    (show 0<d by norm_num [d]) lo
  have ev : |v k-s k|≤121500*(1/10^10+(TransitionNodes.radius (tailNode 1):ℝ)) :=
    (norm_le_pi_norm (v-s) k).trans full
  have sec:=Cold.second_secants k l
  dsimp only at sec
  rw [Cold.center_input] at sec
  have es : |s k-finalBlock 1 k l|≤102/10^11 := by
    simpa only [s,d,axisSecant,Pi.smul_apply,smul_eq_mul,Pi.sub_apply,div_eq_inv_mul] using sec
  have tr:=abs_add_le (v k-s k) (s k-finalBlock 1 k l)
  rw [sub_add_sub_cancel] at tr
  change |v k-finalBlock 1 k l|≤_
  linarith only [tr,ev,es,hi]

theorem closed_second_entries (z : RowArray) (hz : z∈closedBall 0 1) (k l : Fin 4) :
    |entryError z 1 k l| ≤ 8/10^5 :=
  (closed_second_entries_sharp z hz k l).trans (by norm_num)

theorem first_entries_of_offsets_sharp (curves : Fin 4 → Fin 16 → HotPoly.Curve)
    (cert : ∀ l, HotPoly.FirstOffsetCertificate l (curves l))
    (z : RowArray) (hz : z∈closedBall 0 1) (k l : Fin 4) :
    |entryError z 0 k l| ≤26/10^6 := by
  let d : ℝ := 1/10^10
  let x:=nodes z (fourArc 0).castSucc
  let s:=axisSecant 0 l d
  let v:=fderiv ℝ (physicalEndpoints (fourArc 0)) x (axis l)
  have lo := (Rat.cast_le (K:=ℝ)).mpr HotPoly.first_radius.1
  have hi := (Rat.cast_le (K:=ℝ)).mpr HotPoly.first_radius.2
  push_cast at lo hi
  have full := endpoint_axis_secant 0 l (box_node hz 0) (by norm_num : (0:ℝ)≤121500)
    (fun _ _ hx hy => Warm.endpoint_axis_lipschitz actual_shift actual_jac 0 l hx hy)
    (show 0<d by norm_num [d]) lo
  have ev : |v k-s k|≤121500*(1/10^10+(TransitionNodes.radius (tailNode 0):ℝ)) :=
    (norm_le_pi_norm (v-s) k).trans full
  have es : |s k-finalBlock 0 k l|≤102/10^8 :=
    HotPoly.first_secant_of_certificate l (curves l) (cert l) k
  have tr := abs_add_le (v k-s k) (s k-finalBlock 0 k l)
  rw [sub_add_sub_cancel] at tr
  change |v k-finalBlock 0 k l|≤_
  linarith only [tr,ev,es,hi]

theorem first_entries_of_offsets (curves : Fin 4 → Fin 16 → HotPoly.Curve)
    (cert : ∀ l, HotPoly.FirstOffsetCertificate l (curves l))
    (z : RowArray) (hz : z∈closedBall 0 1) (k l : Fin 4) :
    |entryError z 0 k l|≤5/10^4 :=
  (first_entries_of_offsets_sharp curves cert z hz k l).trans (by norm_num)

#print axioms closed_second_entries_sharp
#print axioms closed_second_entries
#print axioms first_entries_of_offsets_sharp
#print axioms first_entries_of_offsets
end HopfSpec.MixedReport.FourGain
