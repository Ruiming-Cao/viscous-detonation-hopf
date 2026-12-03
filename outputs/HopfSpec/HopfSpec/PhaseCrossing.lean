import HopfSpec.PhaseSection

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec

/-- Every initial point of the explicit entry box has an exact short solution
and one crossing of the frozen marker. The two inverse slope bounds enclose
the crossing time using the initial volume alone. -/
theorem phase_entry_crossing {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {x : ProfilePoint} (hx : phaseEntry x) :
    ∃ u : ℝ → ProfilePoint, u 0=x ∧ solvesOn (fun _ => profileField a) u 0 (1/10000) ∧
      (∀ t ∈ Icc (0:ℝ) (1/10000), phaseBox (u t)) ∧
      ∃ s ∈ Ioo (0:ℝ) (1/10000), u s 0=marker ∧
        (marker-x 0)/4 ≤ s ∧ s ≤ (marker-x 0)/3 ∧
        (∀ t ∈ Icc (0:ℝ) (1/10000), u t 0=marker → t=s) := by
  let B := closedBall x (1/1000)
  have sm y (hy : y ∈ B) : ContDiffAt ℝ 3 (profileField a) y := by
    have b := phase_entry_tube hx hy
    apply field_hot_smooth
    · linarith only [b.1.1]
    · unfold ignitionTemp
      linarith only [b.2.1.1]
  have cont : ContinuousOn (fderiv ℝ (profileField a)) B := fun y hy =>
    ((sm y hy).fderiv_right (m := 2) (by norm_num)).continuousAt.continuousWithinAt
  obtain ⟨K,hK⟩ := (isCompact_closedBall x (1/1000)).exists_bound_of_continuousOn cont
  have lp := tubeLipschitz_of_jacobian (fun y (hy : y ∈ B) =>
    ((sm y hy).differentiableAt (by norm_num)).hasFDerivAt.hasFDerivWithinAt) hK
  let pb : PicardLindelof ProfilePoint := {
    toFun := fun _ => profileField a, tMin := 0, tMax := 1/10000,
    t₀ := ⟨0,le_rfl,by norm_num⟩, x₀ := x, C := 10, R := 1/1000, L := Real.toNNReal K,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,by norm_num⟩, hR := by norm_num, lipschitz := fun _ _ => lp,
      cont := fun _ _ => continuousOn_const,
      norm_le := fun _ _ y hy => (phase_box_field ha (phase_entry_tube hx hy)).2.2,
      C_mul_le_R := by norm_num } }
  obtain ⟨u,initial,sol,tube⟩ := picard_in_ball pb
  change u 0=x at initial
  change solvesOn (fun _ => profileField a) u 0 (1/10000) at sol
  have box t (ht : t ∈ Icc (0:ℝ) (1/10000)) := phase_entry_tube hx (tube t ht)
  have h₀ : (0:ℝ) ∈ Icc 0 (1/10000) := ⟨le_rfl,by norm_num⟩
  have h₁ : (1/10000:ℝ) ∈ Icc 0 (1/10000) := ⟨by norm_num,le_rfl⟩
  have gap := marker_secant ha sol box h₀ h₁ h₁.1
  have vc : ContinuousOn (fun t => u t 0) (Icc (0:ℝ) (1/10000)) :=
    fun t ht => ((hasDerivWithinAt_pi.mp (sol t ht)) 0).continuousWithinAt
  have hl : u 0 0 < marker := by rw [initial]; linarith only [hx.1.2]
  have hr : marker < u (1/10000) 0 := by rw [initial] at gap; linarith only [gap.1,hx.1.1]
  obtain ⟨s,hs,eqn⟩ := intermediate_value_Icc h₁.1 vc (show marker ∈ Icc (u 0 0) (u (1/10000) 0)
    from ⟨hl.le,hr.le⟩)
  have time := marker_secant ha sol box h₀ hs hs.1
  change u s 0=marker at eqn
  rw [eqn,initial] at time
  refine ⟨u,initial,sol,box,s,⟨?_,?_⟩,eqn,by linarith only [time.2],by linarith only [time.1],?_⟩
  · linarith only [time.2,hx.1.2]
  · linarith only [time.1,hx.1.1]
  · intro t ht hmark
    rcases le_total t s with h|h
    · have g := (marker_secant ha sol box ht hs h).1
      rw [hmark,eqn] at g
      linarith
    · have g := (marker_secant ha sol box hs ht h).1
      rw [hmark,eqn] at g
      linarith

/-- Rational rounding of the candidate at ξ = -4e-5 in section-centered
coordinates. This validates a local launch, independently of the remote tails. -/
def baseEntryPoint : ProfilePoint := ![627865/1000000,298006/1000000,934209/1000000,65790/1000000]

theorem base_entry_mem : phaseEntry baseEntryPoint := by
  change (marker-2/10000 ≤ (627865:ℝ)/1000000 ∧ (627865:ℝ)/1000000 ≤ marker-1/10000) ∧ _
  constructor
  · constructor <;> linarith only [marker_bounds.1,marker_bounds.2]
  · change ((297:ℝ)/1000 ≤ 298006/1000000 ∧ (298006:ℝ)/1000000 ≤ 299/1000) ∧
      ((933:ℝ)/1000 ≤ 934209/1000000 ∧ (934209:ℝ)/1000000 ≤ 936/1000) ∧
      (64:ℝ)/1000 ≤ 65790/1000000 ∧ (65790:ℝ)/1000000 ≤ 67/1000
    norm_num

theorem base_entry_exact_crossing :
    ∃ u : ℝ → ProfilePoint, u 0=baseEntryPoint ∧
      solvesOn (fun _ => profileField leftParam) u 0 (1/10000) ∧
      (∀ t ∈ Icc (0:ℝ) (1/10000), phaseBox (u t)) ∧
      ∃ s ∈ Icc (35/1000000:ℝ) (50/1000000), u s 0=marker ∧
        ∀ t ∈ Icc (0:ℝ) (1/10000), u t 0=marker → t=s := by
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  obtain ⟨u,start,sol,box,s,_,hit,lo,hi,uniq⟩ := phase_entry_crossing ha base_entry_mem
  change (marker-(627865:ℝ)/1000000)/4 ≤ s at lo
  change s ≤ (marker-(627865:ℝ)/1000000)/3 at hi
  exact ⟨u,start,sol,box,s,⟨by linarith only [lo,marker_bounds.1],
    by linarith only [hi,marker_bounds.2]⟩,hit,uniq⟩

/-- The rational launch gives a segment of the original stationary PDE.
The speed below is the spatial derivative of specific volume at the marker. -/
theorem base_entry_physical_crossing :
    ∃ (u : ℝ → ProfilePoint) (s : ℝ), u 0 = baseEntryPoint ∧
      s ∈ Icc (35/1000000:ℝ) (50/1000000) ∧ u s 0=marker ∧
      (∀ t ∈ Icc (0:ℝ) (1/10000), u t 0=marker → t=s) ∧
      deriv (fun t => u t 0) s ∈ Icc (3:ℝ) 4 ∧
      (∀ t ∈ Icc (0:ℝ) (1/10000), admissible (liftProfilePoint (u t))) ∧
      ∀ t ∈ Ioo (0:ℝ) (1/10000), rhs leftParam (fun t => liftProfilePoint (u t)) t = 0 := by
  obtain ⟨u,start,sol,box,s,hs,mark,uniq⟩ := base_entry_exact_crossing
  have hs' : s ∈ Ioo (0:ℝ) (1/10000) :=
    ⟨by linarith only [hs.1],by linarith only [hs.2]⟩
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have normal := phase_box_field ha (box s (Ioo_subset_Icc_self hs'))
  have deriv := (((hasDerivWithinAt_pi.mp (sol s (Ioo_subset_Icc_self hs'))) 0).hasDerivAt
    (Icc_mem_nhds hs'.1 hs'.2)).deriv
  have vol t (ht : t ∈ Icc (0:ℝ) (1/10000)) : 0 < u t 0 := by linarith only [(box t ht).1.1]
  refine ⟨u,s,start,hs,mark,uniq,?_,?_,fun _ ht => profileField_stationary sol (fun t h => vol t (Ioo_subset_Icc_self h)) ht⟩
  · rw [deriv]; exact ⟨normal.1,normal.2.1⟩
  · intro t ht
    have b := box t ht
    refine ⟨vol t ht,?_,?_,?_⟩
    · change 0 < (u t 1 + (1-u t 0)^2/2) - (1-u t 0)^2/2
      linarith only [b.2.1.1]
    · change 0 ≤ u t 2; linarith only [b.2.2.1.1]
    · change u t 2 ≤ 1; linarith only [b.2.2.1.2]

end HopfSpec
