import Round2qOrbit

noncomputable section
open Set Metric Filter
open scoped Topology
namespace HopfSpec.MixedReport
open LeftArc.WeightedBatch

/-- The absolute physical state at the last shooting node. -/
def freshNode (z : RowArray) : ProfilePoint := burntPoint + physicalNodes (nodes z) 676

theorem freshNode_cap {z : RowArray} (hz : z ∈ closedBall 0 1) :
    tailEnergy (freshCoordinates (freshNode z)) ≤ (1/2000:ℝ)^2 :=
  (shifted_fresh_box (last_node_in_box hz) terminalShift_small (by rfl)).1

theorem freshNode_plane {b X H} {z : RowArray} (sol : systemConditions b X H z) :
    freshNode z 2 + freshNode z 3 = 1 := by
  change (0+(nodes z 676+terminalShift) 2)+(0+(nodes z 676+terminalShift) 3)=1
  simpa only [zero_add,terminal_plane] using sol.2.2.2

theorem profileField_eq_on_cold (a a' : ℝ) {p : ProfilePoint} (cold : p 1 ≤ ignitionTemp) :
    profileField a p = profileField a' p := by
  have e : internal (liftProfilePoint p) = p 1 := by simp [internal,liftProfilePoint]
  simp only [profileField,consumption,e,ignition,if_neg (not_lt.mpr cold),mul_zero,zero_mul]

/-- A single cold trajectory at the prescribed endpoint solves every parameter field. -/
theorem freshNode_common_tail {b X H} {z : RowArray} (hz : z ∈ closedBall 0 1)
    (sol : systemConditions b X H z) :
    ∃ w : ℝ → ProfilePoint, w 0=freshNode z ∧ Tendsto w atTop (𝓝 freshPoint) ∧
      ∀ t ∈ Ici (0:ℝ), w t 1 ≤ ignitionTemp ∧
        ∀ a : ℝ, HasDerivWithinAt w (profileField a (w t)) (Ici 0) t := by
  obtain ⟨w,init,lim,eqn⟩ := (fresh_stable_set_iff leftParam _ (freshNode_cap hz)).2
    (freshNode_plane sol)
  refine ⟨w,init,lim,fun t ht => ⟨(eqn t ht).2,fun a => ?_⟩⟩
  rw [profileField_eq_on_cold a leftParam (eqn t ht).2]
  exact (eqn t ht).1

theorem local_branch_in_closed_ball {g : ℝ → RowArray} {z : RowArray} {a : ℝ}
    (hz : z ∈ ball 0 1) (eqn : g a=z) (h : ContinuousAt g a) :
    ∀ᶠ s in 𝓝 a, g s ∈ closedBall 0 1 := by
  have inside : g a ∈ ball 0 1 := eqn ▸ hz
  have small : ∀ᶠ s in 𝓝 a, g s ∈ ball 0 1 := h (isOpen_ball.mem_nhds inside)
  exact small.mono (fun _ hx => ball_subset_closedBall hx)

#print axioms freshNode_cap
#print axioms freshNode_plane
#print axioms profileField_eq_on_cold
#print axioms freshNode_common_tail
#print axioms local_branch_in_closed_ball
end HopfSpec.MixedReport
