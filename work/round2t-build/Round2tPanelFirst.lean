import Round2tPanelFlow

noncomputable section
namespace HopfSpec.MixedReport
open Metric Set LeftArc.WeightedBatch VolumeFlow Round2sNodes

/-- Direct panel certificate for the original calibrated vector field. -/
theorem first_jump_of_panels_full (p dp : Fin 16 → ℝ → ProfilePoint) {L U : QVec}
    (hd : ∀ j t, t∈Icc 0 (1/64:ℝ) → HasDerivWithinAt (p j) (dp j t) (Icc 0 (1/64)) t)
    (win : ∀ j t, t∈Icc 0 (1/64:ℝ) → InPhysicalWindow (p j t))
    (start : p 0 0=realVec L) (finish : p 15 (1/64)=realVec U)
    (links : ∀ j : Fin 15, ‖p j.castSucc (1/64)-p j.succ 0‖≤1/10^32)
    (initial : entryOK 0 L) (terminal : exitOKAt 0 U (2/10^19))
    (resid : ∀ j t, t∈Icc 0 (1/64:ℝ) → ‖dp j t-profileField leftParam (p j t)‖≤5/10^24) (k : Fin 4) :
    |physicalEndpoints (fourArc 0) (nodes 0 (fourArc 0).castSucc) k-
      nodes 0 (fourArc 0).succ k-(LastRow.mid 0 k:ℝ)| ≤ 1/10^18 := by
  let x := nodes 0 (fourArc 0).castSucc
  have hx := node_in_entrance (z:=0) (by simp) (TransitionNodes.globalNode (tailNode 0))
  rw [TransitionMatching.archived_new] at hx
  have box : ‖x-TransitionNodes.center (tailNode 0)‖≤(TransitionNodes.radius (tailNode 0):ℝ) := hx
  have e0 : ‖burntPoint+x-p 0 0‖≤1/10^50 := by
    rw [start,norm_sub_rev]
    exact entry_sound initial
  have result := hot_sixteen 0 box p dp hd win e0 links resid
  have err := (norm_le_pi_norm (burntPoint+trajectory (1/4) x-p 15 (1/64)) k).trans result
  change |(burntPoint k+trajectory (1/4) x k)-p 15 (1/64) k|≤_ at err
  rw [finish] at err
  have endpt : |realVec U k-(burntPoint k+nodes 0 (fourArc 0).succ k)-(LastRow.mid 0 k:ℝ)|
      ≤ (2/10^19:ℝ) := by
    simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat,Pi.add_apply] using exit_sound_at terminal k
  change |trajectory (1/4) x k-nodes 0 (fourArc 0).succ k-(LastRow.mid 0 k:ℝ)|≤_
  exact abs_le.mpr ⟨by linarith only [(abs_le.mp err).1,(abs_le.mp endpt).1],
                     by linarith only [(abs_le.mp err).2,(abs_le.mp endpt).2]⟩
/-- An approximate curve on segment 672 may use the certified rational
    reaction rate. The endpoint conclusion uses the original calibrated ODE. -/
theorem first_jump_of_panels (p dp : Fin 16 → ℝ → ProfilePoint) {L U : QVec}
    (hd : ∀ j t, t∈Icc 0 (1/64:ℝ) → HasDerivWithinAt (p j) (dp j t) (Icc 0 (1/64)) t)
    (win : ∀ j t, t∈Icc 0 (1/64:ℝ) → InPhysicalWindow (p j t))
    (start : p 0 0=realVec L) (finish : p 15 (1/64)=realVec U)
    (links : ∀ j : Fin 15, ‖p j.castSucc (1/64)-p j.succ 0‖≤1/10^32)
    (initial : entryOK 0 L) (terminal : exitOKAt 0 U (2/10^19))
    (resid : ∀ j t, t∈Icc 0 (1/64:ℝ) → ‖dp j t-RateAudit.midProfileField (p j t)‖≤1/10^24) (k : Fin 4) :
    |physicalEndpoints (fourArc 0) (nodes 0 (fourArc 0).castSucc) k-
      nodes 0 (fourArc 0).succ k-(LastRow.mid 0 k:ℝ)| ≤ 1/10^18 := by
  have R j t (ht : t∈Icc (0:ℝ) (1/64)) : ‖dp j t-profileField leftParam (p j t)‖≤5/10^24 := by
    obtain ⟨_,en,n,jb⟩ := win j t ht
    have z : |p j t 2|≤103/100 := abs_le.mpr
      ⟨by linarith only [n.1,jb.2],by linarith only [n.2,jb.1]⟩
    have rate := RateAudit.physical_rate_error en.2 z
    rw [norm_sub_rev] at rate
    have triangle := dist_triangle (dp j t) (RateAudit.midProfileField (p j t)) (profileField leftParam (p j t))
    simp only [dist_eq_norm] at triangle
    linarith only [triangle,rate,resid j t ht]
  exact first_jump_of_panels_full p dp hd win start finish links initial terminal R k

#print axioms first_jump_of_panels_full
#print axioms first_jump_of_panels
end HopfSpec.MixedReport

