import Round2wFirstCertificate
noncomputable section
open Set Metric
namespace HopfSpec.HotPoly
open TransitionNodes Round2sNodes VolumeFlow MixedReport

private theorem panel_close {x : ProfilePoint} (hx : ‖x-center (tailNode 0)‖≤(radius (tailNode 0):ℝ))
    (p : Fin 16 → Curve) (data : ∀ j, DataOK (p j))
    (act : ∀ j t, t∈Icc 0 (1/64:ℝ) →
      |value (p j).e t-ignition leftParam ((point (p j) t) 1)|≤1/10^25)
    (link : ∀ j : Fin 15, ∀ k : Fin 4,
      |endpointQ (p j.castSucc) 1 k-endpointQ (p j.succ) (-1) k|≤(1/10^32:ℚ))
    (ini : ‖realVec (endpointQ (p 0) (-1))-(burntPoint+x)‖≤1/10^50) (k : Fin 4) :
    |burntPoint k+physicalEndpoints (fourArc 0) x k-(endpointQ (p 15) 1 k:ℝ)|≤8/10^19 := by
  have seam (j : Fin 15) : ‖point (p j.castSucc) (1/64)-point (p j.succ) 0‖≤1/10^32 := by
    rw [end_value _ 1 _ (by norm_num [arg]),end_value _ (-1) _ (by norm_num [arg])]
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤1/10^32)).mpr
    intro a
    change |((endpointQ (p j.castSucc) 1 a : ℚ):ℝ) - ((endpointQ (p j.succ) (-1) a:ℚ):ℝ)|≤_
    have b := (Rat.cast_le (K:=ℝ)).mpr (link j a)
    push_cast at b; exact b
  have ep := hot_sixteen 0 hx (fun j => point (p j)) (fun j => slope (p j))
    (fun j t _ => (point_deriv _ t).hasDerivWithinAt) (fun j _ ht => physical_window (data j) ht)
    (by change ‖burntPoint+x-point (p 0) 0‖≤_; rw [end_value _ (-1) _ (by norm_num [arg]),norm_sub_rev]; exact ini)
    seam (fun j t ht => true_residual (data j) ht (act j t ht))
  have e := (norm_le_pi_norm (burntPoint+trajectory (1/4) x-point (p 15) (1/64)) k).trans ep
  rw [end_value _ 1 _ (by norm_num [arg])] at e
  exact e

theorem first_secant_of_certificate (l : Fin 4) (p : Fin 16 → Curve)
    (c : FirstOffsetCertificate l p) (k : Fin 4) :
    |axisSecant 0 l (1/10^10) k-finalBlock 0 k l|≤102/10^8 := by
  let x := nodes 0 (fourArc 0).castSucc
  let d := (1/10^10:ℝ) • PhysicalMatching.axis l
  have x0 : x=center (tailNode 0) := Cold.center_input 0
  have h0 : ‖x-center (tailNode 0)‖≤(radius (tailNode 0):ℝ) := by
    rw [x0,sub_self,norm_zero]; exact (Rat.cast_pos.mpr (radius_pos _)).le
  have wd := (Rat.cast_le (K:=ℝ)).mpr first_radius.1
  push_cast at wd
  have hd : ‖x+d-center (tailNode 0)‖≤(radius (tailNode 0):ℝ) := by
    rw [←x0,add_sub_cancel_left]
    refine le_trans ((pi_norm_le_iff_of_nonneg (by norm_num : 0≤(1/10^10:ℝ))).mpr ?_) wd
    intro n; change |(1/10^10:ℝ)*(if l=n then 1 else 0)| ≤ _
    split
    · rw [mul_one,abs_of_pos (by positivity)]
    · simp
  have eqn : realVec (endpointQ (p 0) (-1))-(burntPoint+(x+d)) =
      realVec (fun n => endpointQ (p 0) (-1) n-(if n=l then 1/10^10 else 0))-(burntPoint+x) := by
    ext n; change _ - (_+(_+d n)) = ((_ - (if n=l then 1/10^10 else 0) : ℚ):ℝ) - _
    dsimp [d,realVec,PhysicalMatching.axis]
    by_cases h : n=l
    · simp [h]; ring
    · simp [h,Ne.symm h]
  have e := panel_close hd p c.data c.activation c.links (by rw [eqn]; exact entry_sound c.entry) k
  have b := panel_close h0 panel panel_data (fun j _ ht => panel_activation j ht)
    panel_linkQ (entry_sound panel_initial) k
  have f := (Rat.cast_le (K:=ℝ)).mpr (c.exit k)
  push_cast at f
  unfold axisSecant
  rw [←x0]
  change |(1/10^10:ℝ)⁻¹*(physicalEndpoints (fourArc 0) (x+d) k-physicalEndpoints (fourArc 0) x k)-
    (rawBlock 320 k l:ℝ)|≤_
  apply abs_le.mpr
  constructor <;> linarith only [(abs_le.mp e).1,(abs_le.mp e).2,(abs_le.mp b).1,
    (abs_le.mp b).2,(abs_le.mp f).1,(abs_le.mp f).2]

end HopfSpec.HotPoly

