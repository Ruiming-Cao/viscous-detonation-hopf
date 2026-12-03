import Round2sFirst

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow
open TransitionNodes

/-- Local physical time for a panel of the original calibrated trajectory. -/
theorem hot_panel (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ))
    {a h : ℝ} (ha : 0≤a) (hend : a+h≤1/4)
    (p dp : ℝ → ProfilePoint)
    (hd : ∀ s∈Icc 0 h, HasDerivWithinAt p (dp s) (Icc 0 h) s)
    (win : ∀ s∈Icc 0 h, InPhysicalWindow (p s))
    {ε δ : ℝ} (ini : ‖burntPoint+trajectory a x-p 0‖≤δ)
    (resid : ∀ s∈Icc 0 h, ‖dp s-profileField leftParam (p s)‖≤ε)
    {s : ℝ} (hs : s∈Icc 0 h) :
    ‖burntPoint+trajectory (a+s) x-p s‖ ≤ gronwallBound δ 64 ε s := by
  let Y t := burntPoint+trajectory (a+t) x
  let z t := Y t-p t
  have mem : MapsTo (fun t => a+t) (Icc 0 h) (Icc 0 (1/4:ℝ)) :=
    fun t ht => ⟨add_nonneg ha ht.1,(add_le_add_left ht.2 a).trans hend⟩
  have val:=last_four_valid i hx
  have der (t : ℝ) (ht : t∈Icc 0 h) :
      HasDerivWithinAt z (profileField leftParam (Y t)-dp t) (Icc 0 h) t := by
    have d := (val.2.1 _ (mem ht)).scomp t (((hasDerivAt_id t).const_add a).hasDerivWithinAt) mem
    apply HasDerivWithinAt.sub _ (hd t ht)
    simpa only [Y,Function.comp_def,id_eq,one_smul] using d.const_add burntPoint
  have est (t : ℝ) (ht : t∈Icc 0 h) :
      ‖profileField leftParam (Y t)-dp t‖≤64*‖z t‖+ε := by
    have lip:=physical_lip64 (actual_physical_window i hx (mem ht)) (win t ht)
    rw [dist_eq_norm] at lip
    have re:=resid t ht
    rw [norm_sub_rev] at re
    exact (show ‖profileField leftParam (Y t)-dp t‖≤_ by
      simpa only [dist_eq_norm] using dist_triangle (profileField leftParam (Y t)) (profileField leftParam (p t)) (dp t)).trans
      (add_le_add lip re)
  have start : ‖z 0‖≤δ := by simpa only [z,Y,add_zero] using ini
  simpa only [sub_zero] using (norm_le_gronwallBound_of_norm_deriv_right_le
    (fun t ht => (der t ht).continuousWithinAt)
    (fun t ht => (der t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
    start (fun t ht => est t (Ico_subset_Icc_self ht)) s hs)

def panelBudget : ℕ → ℚ
  | 0 => 1/10^50
  | n+1 => panelBudget n*(68/25)+(5/10^24)/64*(68/25-1)+1/10^32

private theorem panelBudget_pos (n : ℕ) : 0 ≤ panelBudget n := by
  induction n with
  | zero => norm_num [panelBudget]
  | succ n ih => rw [panelBudget]; positivity

private theorem accum (n : ℕ) :
    gronwallBound (panelBudget n : ℝ) 64 (5/10^24) (1/64) + 1/10^32 ≤ (panelBudget (n+1) : ℝ) := by
  have chk : expCheck (NonemptyInterval.pure 1) (igInterval 2 (68/25)) 2 9=true := by decide +kernel
  have he := (expCheck_sound chk (x:=((1:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).2
  norm_num [igInterval] at he
  have pos : 0 ≤ (panelBudget n:ℝ) := by exact_mod_cast panelBudget_pos n
  rw [gronwallBound_of_K_ne_0 (by norm_num : (64:ℝ)≠0),panelBudget]
  push_cast
  norm_num
  nlinarith only [he,mul_le_mul_of_nonneg_left he pos]

set_option maxRecDepth 8192
set_option maxHeartbeats 1200000

/-- Sixteen local curves may have independent endpoint truncation. -/
theorem hot_sixteen (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ))
    (p dp : Fin 16 → ℝ → ProfilePoint)
    (hd : ∀ j s, s∈Icc 0 (1/64:ℝ) → HasDerivWithinAt (p j) (dp j s) (Icc 0 (1/64)) s)
    (win : ∀ j s, s∈Icc 0 (1/64:ℝ) → InPhysicalWindow (p j s))
    (ini : ‖burntPoint+x-p 0 0‖≤1/10^50)
    (links : ∀ j : Fin 15, ‖p j.castSucc (1/64)-p j.succ 0‖ ≤ 1/10^32)
    (R : ∀ j s, s∈Icc 0 (1/64:ℝ) → ‖dp j s-profileField leftParam (p j s)‖≤5/10^24) :
    ‖burntPoint+trajectory (1/4) x-p 15 (1/64)‖≤8/10^19 := by
  let time (j : ℕ) := (j:ℝ)/64
  have local_end (j : Fin 16)
      (entry : ‖burntPoint+trajectory (time j.val) x-p j 0‖ ≤ (panelBudget j.val:ℝ)) :
      ‖burntPoint+trajectory (time (j.val+1)) x-p j (1/64)‖ + 1/10^32 ≤ (panelBudget (j.val+1):ℝ) := by
    have stop : time j.val + 1/64 ≤ 1/4 := by
      have h : (j.val:ℝ)≤15 := by exact_mod_cast (show j.val ≤ 15 by omega)
      dsimp [time]; linarith
    have t:=hot_panel i hx (a:=time j.val) (h:=1/64) (by dsimp [time]; positivity)
      stop (p j) (dp j) (hd j) (win j) entry (R j) (right_mem_Icc.mpr (by norm_num))
    have eqt : time j.val + 1/64 = time (j.val+1) := by dsimp [time]; push_cast; ring
    rw [eqt] at t
    exact (add_le_add_right t _).trans (accum j.val)
  have start (j : Fin 16) : ‖burntPoint+trajectory (time j.val) x-p j 0‖≤(panelBudget j.val:ℝ) := by
    induction j using Fin.induction with
    | zero =>
      simpa [time,panelBudget,(last_four_valid i hx).1] using ini
    | succ j ih =>
      have prev:=local_end j.castSucc ih
      have tri:=dist_triangle (burntPoint+trajectory (time (j.val+1)) x) (p j.castSucc (1/64)) (p j.succ 0)
      simp only [dist_eq_norm] at tri
      exact tri.trans ((add_le_add_left (links j) _).trans prev)
  have last:= local_end 15 (start 15)
  have hnum : (panelBudget 16:ℝ) ≤ (8/10^19:ℝ) := by
    have h : panelBudget 16≤(8/10^19:ℚ) := by decide +kernel
    have h' := Rat.cast_le (K:=ℝ) |>.mpr h
    push_cast at h'; exact h'
  change ‖burntPoint+trajectory ((16:ℝ)/64) x-p 15 (1/64)‖ + 1/10^32 ≤ (panelBudget 16:ℝ) at last
  rw [show (16:ℝ)/64=1/4 by norm_num] at last
  linarith only [last,hnum]

#print axioms hot_sixteen
end HopfSpec.VolumeFlow
