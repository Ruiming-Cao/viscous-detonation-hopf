import HopfSpec.FreshManifold
import HopfSpec.BurntTraceIncrements

noncomputable section
open Set Metric
namespace HopfSpec

/-- A constant-flux section of the cold chart, with volume and energy as coordinates. -/
def coldSlice (σ : ℝ) (c : CutoffPoint) : ProfilePoint := freshChart ![c 0,c 1,σ]

theorem cold_slice_eq_iff (σ : ℝ) (c : CutoffPoint) (x : ProfilePoint) :
    coldSlice σ c=x ↔ x 0=1+c 0 ∧ x 1=freshEnergy+c 1 ∧ x 2+x 3=1 ∧ x 3=σ := by
  constructor
  · rintro rfl
    refine ⟨rfl,rfl,?_,rfl⟩
    change 1-σ+σ=1
    ring
  · rintro ⟨h₀,h₁,h₂,h₃⟩
    funext i
    fin_cases i
    · exact h₀.symm
    · exact h₁.symm
    · change 1-σ=x 2
      linarith
    · exact h₃.symm

theorem cold_slice_unique_labels {σ : ℝ} {x : ProfilePoint} (h : x 2+x 3=1) (j : x 3=σ) :
    ∃! c : CutoffPoint, coldSlice σ c=x := by
  refine ⟨![x 0-1,x 1-freshEnergy], (cold_slice_eq_iff ..).2 ⟨?_,?_,h,j⟩,?_⟩
  · change x 0=1+(x 0-1)
    ring
  · change x 1=freshEnergy+(x 1-freshEnergy)
    ring
  · intro c hc
    obtain ⟨hv,he,_⟩ := (cold_slice_eq_iff ..).1 hc
    funext i
    fin_cases i
    · change c 0=x 0-1
      linarith
    · change c 1=x 1-freshEnergy
      linarith

/-- An exact cold half-line with the estimate provided by fresh_stable_tail. -/
def ColdRun (a : ℝ) (b : TailCoord) (w : ℝ → ProfilePoint) : Prop :=
  w 0=freshChart b ∧ ∀ t ∈ Ici (0:ℝ),
    HasDerivWithinAt w (profileField a (w t)) (Ici 0) t ∧
    w t 2+w t 3=1 ∧ w t 1 ≤ ignitionTemp ∧
    dist (w t) freshPoint ≤ Real.sqrt (tailEnergy b)*Real.exp (-10*t)

theorem cold_slice_flux_rate {a : ℝ} {b : TailCoord} {w : ℝ → ProfilePoint}
    (hb : tailEnergy b ≤ (1/2000:ℝ)^2) (h : ColdRun a b w) {t : ℝ} (ht : 0 ≤ t) :
    let k := (w t 0)^2/diffusivity
    19 ≤ k ∧ k ≤ 21 ∧ HasDerivWithinAt (fun s => w s 3) (-k*w t 3) (Ici 0) t := by
  have hs := Real.sqrt_le_sqrt hb
  rw [Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 1/2000)] at hs
  have he : Real.exp (-10*t) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
  have bound := (h.2 t ht).2.2.2.trans ((mul_le_of_le_one_right (Real.sqrt_nonneg _) he).trans hs)
  have hv : |w t 0-1| ≤ 1/2000 := (dist_pi_le_iff (by norm_num : (0:ℝ) ≤ 1/2000)).mp bound 0
  obtain ⟨lo,hi⟩ := abs_le.mp hv
  have lo' : (1999/2000:ℝ) ≤ w t 0 := by linarith
  have hi' : w t 0 ≤ (2001/2000:ℝ) := by linarith
  have pos : 0 < w t 0 := by linarith
  refine ⟨?_,?_,?_⟩
  · unfold diffusivity
    nlinarith only [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 1999/2000) lo' 2]
  · unfold diffusivity
    nlinarith only [pow_le_pow_left₀ pos.le hi' 2]
  · have d := hasDerivWithinAt_pi.mp (h.2 t ht).1 3
    rw [profileField_eq_components a pos.ne'] at d
    convert d using 1
    change -(_^2/diffusivity)*_ = rate a*ignition a (w t 1)*w t 2 - _^2*_/diffusivity
    rw [ignition,if_neg (not_lt.mpr (h.2 t ht).2.2.1)]
    ring

theorem cold_slice_flux_decay {a : ℝ} {b : TailCoord} {w : ℝ → ProfilePoint}
    (hb : tailEnergy b ≤ (1/2000:ℝ)^2) (h : ColdRun a b w) :
    AntitoneOn (fun t => Real.exp (38*t)*(w t 3)^2) (Ici 0) := by
  let k t := (w t 0)^2/diffusivity
  have hd (t : ℝ) (ht : t ∈ Ici (0:ℝ)) :
      HasDerivWithinAt (fun s => Real.exp (38*s)*(w s 3)^2)
        (Real.exp (38*t)*(38-2*k t)*(w t 3)^2) (Ici 0) t := by
    have de := (((hasDerivAt_id t).const_mul 38).exp).hasDerivWithinAt (s := Ici (0:ℝ))
    convert de.mul ((cold_slice_flux_rate hb h ht).2.2.pow 2) using 1
    dsimp [k]
    ring
  apply antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici (0:ℝ)) (fun t ht => (hd t ht).continuousWithinAt)
    (fun t ht => (hd t (interior_subset ht)).mono interior_subset)
  intro t ht
  have bound : 19 ≤ k t := (cold_slice_flux_rate hb h (interior_subset ht)).1
  exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le (by linarith)) (sq_nonneg _)

/-- Each positive level below the initial flux is hit exactly once on a small cold tail. -/
theorem cold_slice_return {a σ : ℝ} {b : TailCoord} {w : ℝ → ProfilePoint}
    (hb : tailEnergy b ≤ (1/2000:ℝ)^2) (h : ColdRun a b w) (hs : 0 < σ) (hj : σ < b 2) :
    ∃! t : ℝ, 0 ≤ t ∧ w t 3=σ := by
  have mono := cold_slice_flux_decay hb h
  have start : w 0 3=b 2 := by rw [h.1]; rfl
  let T := 1+(b 2)^2/σ^2
  have hT : 0 ≤ T := by dsimp [T]; positivity
  have hsq : 0 < σ^2 := sq_pos_of_pos hs
  have scale : (b 2)^2 < Real.exp (38*T)*σ^2 := by
    have m := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (38*T)) hsq.le
    have eqn : T*σ^2=σ^2+(b 2)^2 := by dsimp [T]; field_simp
    nlinarith only [m,eqn,hsq,sq_nonneg (b 2)]
  have decay := mono (left_mem_Ici) hT hT
  simp only [mul_zero, Real.exp_zero,one_mul,start] at decay
  have last : w T 3 ≤ σ := by
    apply le_of_not_gt
    intro high
    have up := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hs.le high.le 2) (Real.exp_pos (38*T)).le
    linarith only [up,scale,decay]
  have cont : ContinuousOn (fun t => w t 3) (Icc 0 T) := fun t ht =>
    ((cold_slice_flux_rate hb h ht.1).2.2.continuousWithinAt).mono Icc_subset_Ici_self
  obtain ⟨s,hit,eqn⟩ := intermediate_value_Icc' hT cont (show σ ∈ Icc (w T 3) (w 0 3) from ⟨last,start ▸ hj.le⟩)
  have noTwo {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (lt : x<y) (ex : w x 3=σ) (ey : w y 3=σ) : False := by
    have cmp := mono hx hy lt.le
    change Real.exp (38*y)*(w y 3)^2 ≤ Real.exp (38*x)*(w x 3)^2 at cmp
    rw [ex,ey] at cmp
    exact (not_lt_of_ge cmp) (mul_lt_mul_of_pos_right (Real.exp_lt_exp.mpr (by linarith)) hsq)
  refine ⟨s,⟨hit.1,eqn⟩,?_⟩
  rintro t ⟨ht,et⟩
  exact le_antisymm (le_of_not_gt (fun lt => noTwo hit.1 ht lt eqn et))
    (le_of_not_gt (fun lt => noTwo ht hit.1 lt et eqn))

theorem cold_slice_realization (a : ℝ) {σ : ℝ} {b : TailCoord}
    (hb : tailEnergy b ≤ (1/2000:ℝ)^2) (hs : 0 < σ) (hj : σ < b 2) :
    ∃ w, ColdRun a b w ∧ ∃! t : ℝ, 0 ≤ t ∧ ∃ c : CutoffPoint, coldSlice σ c=w t := by
  obtain ⟨w,hw⟩ := fresh_stable_tail a hb
  have run : ColdRun a b w := hw
  obtain ⟨t,⟨ht,hj'⟩,uniq⟩ := cold_slice_return hb run hs hj
  refine ⟨w,run,t,⟨ht,(cold_slice_unique_labels (run.2 t ht).2.1 hj').exists⟩,?_⟩
  rintro s ⟨hs',c,eqn⟩
  exact uniq s ⟨hs',((cold_slice_eq_iff ..).1 eqn).2.2.2⟩

/-- Every pair in the explicit closed disk starts an exact cold tail.
At positive level the initial flux derivative lies strictly below zero. -/
theorem cold_slice_disk_tails (a : ℝ) {σ : ℝ} (hs : 0 < σ) (c : CutoffPoint)
    (disk : (c 0)^2+(c 1)^2 ≤ (1/2000:ℝ)^2-σ^2) :
    ∃ (w : ℝ → ProfilePoint) (v : ℝ), ColdRun a ![c 0,c 1,σ] w ∧ w 0=coldSlice σ c ∧
      HasDerivWithinAt (fun s => w s 3) v (Ici 0) 0 ∧ -21*σ ≤ v ∧ v ≤ -19*σ := by
  have small : tailEnergy ![c 0,c 1,σ] ≤ (1/2000:ℝ)^2 := by
    change (c 0)^2+(c 1)^2+σ^2 ≤ _
    linarith
  obtain ⟨w,hw⟩ := fresh_stable_tail a small
  have run : ColdRun a ![c 0,c 1,σ] w := hw
  have j : w 0 3=σ := by rw [run.1]; rfl
  obtain ⟨lo,hi,d⟩ := cold_slice_flux_rate small run (le_refl (0:ℝ))
  rw [j] at d
  exact ⟨w,_,run,run.1,d,mul_le_mul_of_nonneg_right (neg_le_neg hi) hs.le,
    mul_le_mul_of_nonneg_right (neg_le_neg lo) hs.le⟩

end HopfSpec
