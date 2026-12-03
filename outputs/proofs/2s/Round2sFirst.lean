import Round2sPhysical
import Round2sPhysicalRate
import Round2sHotLip

noncomputable section
namespace HopfSpec.MixedReport
open Metric Set LeftArc.WeightedBatch VolumeFlow Round2sNodes

/-- An approximate curve on segment 672 may use the certified rational
    reaction rate. The endpoint conclusion uses the original calibrated ODE. -/
theorem first_jump_of_residual (p dp : ℝ → ProfilePoint) {L U : QVec}
    (hd : ∀ t∈Icc 0 (1/4:ℝ), HasDerivWithinAt p (dp t) (Icc 0 (1/4)) t)
    (win : ∀ t∈Icc 0 (1/4:ℝ), InPhysicalWindow (p t))
    (start : p 0=realVec L) (finish : p (1/4)=realVec U)
    (initial : entryOK 0 L) (terminal : exitOKAt 0 U (2/10^19))
    (resid : ∀ t∈Icc 0 (1/4:ℝ), ‖dp t-RateAudit.midProfileField (p t)‖≤1/10^24) (k : Fin 4) :
    |physicalEndpoints (fourArc 0) (nodes 0 (fourArc 0).castSucc) k-
      nodes 0 (fourArc 0).succ k-(LastRow.mid 0 k:ℝ)| ≤ 1/10^18 := by
  let x := nodes 0 (fourArc 0).castSucc
  have hx := node_in_entrance (z:=0) (by simp) (TransitionNodes.globalNode (tailNode 0))
  rw [TransitionMatching.archived_new] at hx
  have box : ‖x-TransitionNodes.center (tailNode 0)‖≤(TransitionNodes.radius (tailNode 0):ℝ) := hx
  have R t (ht : t∈Icc (0:ℝ) (1/4)) : ‖dp t-profileField leftParam (p t)‖≤5/10^24 := by
    obtain ⟨_,en,n,j⟩ := win t ht
    have z : |p t 2|≤103/100 := abs_le.mpr
      ⟨by linarith only [n.1,j.2],by linarith only [n.2,j.1]⟩
    have rate := RateAudit.physical_rate_error en.2 z
    rw [norm_sub_rev] at rate
    have triangle := dist_triangle (dp t) (RateAudit.midProfileField (p t)) (profileField leftParam (p t))
    simp only [dist_eq_norm] at triangle
    linarith only [triangle,rate,resid t ht]
  have e0 : ‖burntPoint+x-p 0‖≤1/10^50 := by
    rw [start,norm_sub_rev]
    exact entry_sound initial
  have result := hot_endpoint 0 box p dp hd win e0 R
  have err := (norm_le_pi_norm (burntPoint+trajectory (1/4) x-p (1/4)) k).trans result
  change |(burntPoint k+trajectory (1/4) x k)-p (1/4) k|≤_ at err
  rw [finish] at err
  have endpt : |realVec U k-(burntPoint k+nodes 0 (fourArc 0).succ k)-(LastRow.mid 0 k:ℝ)|
      ≤ (2/10^19:ℝ) := by
    simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat,Pi.add_apply] using exit_sound_at terminal k
  change |trajectory (1/4) x k-nodes 0 (fourArc 0).succ k-(LastRow.mid 0 k:ℝ)|≤_
  exact abs_le.mpr ⟨by linarith only [(abs_le.mp err).1,(abs_le.mp endpt).1],
                     by linarith only [(abs_le.mp err).2,(abs_le.mp endpt).2]⟩
end HopfSpec.MixedReport
