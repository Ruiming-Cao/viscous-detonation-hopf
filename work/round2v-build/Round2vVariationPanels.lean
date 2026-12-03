import Round2vVariation

noncomputable section
open Set Metric
namespace HopfSpec.MixedReport
open VolumeFlow TransitionNodes PhysicalMatching
set_option maxRecDepth 8192
set_option maxHeartbeats 1200000

/-- A common endpoint enclosure for independent candidate columns on sixteen adjacent panels. -/
theorem four_endpoint_from_panels (i l : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ))
    (p dp : Fin 16 → ℝ → ProfilePoint) (L ε : Fin 16 → ℝ)
    (entry exit : Fin 16 → ℝ)
    (hd : ∀ j s, s∈Icc 0 (1/64:ℝ) → HasDerivWithinAt (p j) (dp j s) (Icc 0 (1/64)) s)
    (jac : ∀ j s, s∈Icc 0 (1/64:ℝ) → ‖jacAlong x (j.val/64+s)‖≤L j)
    (res : ∀ j s, s∈Icc 0 (1/64:ℝ) → ‖dp j s-jacAlong x (j.val/64+s) (p j s)‖≤ε j)
    (start : ‖axis l-p 0 0‖≤entry 0)
    (budget : ∀ j, gronwallBound (entry j) (L j) (ε j) (1/64)≤exit j)
    (joins : ∀ j : Fin 15, exit j.castSucc+‖p j.castSucc (1/64)-p j.succ 0‖≤entry j.succ) :
    ‖fderiv ℝ (physicalEndpoints (fourArc i)) x (axis l)-p 15 (1/64)‖≤exit 15 := by
  let C:=variationColumn x (axis l)
  let time (n : ℕ) := (n:ℝ)/64
  have loc (j : Fin 16) (ini : ‖C (time j.val)-p j 0‖≤entry j) :
      ‖C (time (j.val+1))-p j (1/64)‖≤exit j := by
    have le : (j.val:ℝ)≤15 := by exact_mod_cast (show j.val≤15 by omega)
    have hj : time j.val+1/64≤1/4 := by dsimp [time]; linarith
    have step:=variation_column_panel i hx (axis l) (a:=time j.val) (h:=1/64)
      (by dsimp [time]; positivity) hj (p j) (dp j) (hd j) (jac j) ini (res j) (right_mem_Icc.mpr (by norm_num))
    have et : time j.val + 1/64 = time (j.val+1) := by dsimp [time]; push_cast; ring
    rw [et] at step
    exact step.trans (budget j)
  have ent (j : Fin 16) : ‖C (time j.val)-p j 0‖≤entry j := by
    induction j using Fin.induction with
    | zero => simpa [C,time,(variation_column_ode i hx (axis l)).1] using start
    | succ j ih =>
      have d:=dist_triangle (C (time (j.val+1))) (p j.castSucc (1/64)) (p j.succ 0)
      simp only [dist_eq_norm] at d
      exact d.trans ((add_le_add_right (loc j.castSucc ih) _).trans (joins j))
  rw [four_endpoint_column]
  have last:=loc 15 (ent 15)
  change ‖variationColumn x (axis l) ((16:ℝ)/64)-p 15 (1/64)‖≤exit 15 at last
  rwa [show (16:ℝ)/64=1/4 by norm_num] at last

#print axioms four_endpoint_from_panels
end HopfSpec.MixedReport
