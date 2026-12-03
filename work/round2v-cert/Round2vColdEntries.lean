import Round2vOffsetData
import Round2vColdSecant
import Round2vGainPhysical
noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Cold
open PhysicalMatching MixedReport TransitionNodes LeftArc.WeightedBatch

private theorem index_agrees (j : Fin 4) : globalNode (tailNode j)=(fourArc j).castSucc := by
  apply Fin.ext; change 352+(320+j.val)=672+j.val; omega

private theorem box_node {z : RowArray} (hz : z∈closedBall 0 1) (j : Fin 4) :
    ‖nodes z (fourArc j).castSucc-center (tailNode j)‖≤(TransitionNodes.radius (tailNode j):ℝ) := by
  have h := node_in_entrance hz (fourArc j).castSucc
  rw [←index_agrees,TransitionMatching.archived_new] at h
  simpa only [←index_agrees] using h

private theorem radii : ∀ i : Fin 2, (1/10^10 : ℚ) ≤ TransitionNodes.radius (tailNode (arc i)) ∧
    TransitionNodes.radius (tailNode (arc i)) ≤ 101/10^12 := by decide +kernel

/-- All 32 cold transfer entries at every initial condition in the normalized closed ball. -/
theorem closed_entries (z : RowArray) (hz : z∈closedBall 0 1) (i : Fin 2) (k l : Fin 4) :
    |FourGain.entryError z (arc i) k l| ≤ 22/10^9 := by
  obtain ⟨hc,hi,ho⟩ := offset_checks i l
  have es := cold_secant_sound i l (offsetCurve i l) hc hi ho k
  dsimp only at es
  rw [center_input] at es
  let s := endpointSecant i l (1/10^10)
  have b : |s k - finalBlock (arc i) k l| ≤ 102/10^11 := by
    simpa only [s,endpointSecant,Pi.smul_apply,smul_eq_mul,Pi.sub_apply,div_eq_inv_mul] using es
  have hl : (1/10^10:ℝ)≤(TransitionNodes.radius (tailNode (arc i)):ℝ) := by simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr (radii i).1
  have hu : (TransitionNodes.radius (tailNode (arc i)):ℝ)≤101/10^12 := by simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr (radii i).2
  have ee := axis_secant_error i l (box_node hz (arc i)) (by norm_num : 0<(1/10^10:ℝ)) hl
  let v:=fderiv ℝ (physicalEndpoints (fourArc (arc i))) (nodes z (fourArc (arc i)).castSucc) (axis l)
  have d : |v k-s k|≤100*(1/10^10+(TransitionNodes.radius (tailNode (arc i)):ℝ)) := (norm_le_pi_norm (v-s) k).trans ee
  change |v k-finalBlock (arc i) k l| ≤ _
  have tri := abs_add_le (v k-s k) (s k-finalBlock (arc i) k l)
  rw [sub_add_sub_cancel] at tri
  linarith only [tri,d,b,hu]
end HopfSpec.VolumeFlow.Cold
