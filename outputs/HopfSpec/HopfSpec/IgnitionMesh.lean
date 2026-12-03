import HopfSpec.ColdMeshProfile

noncomputable section
open Set Metric
namespace HopfSpec

/-- Reverse distance from the 9l endpoint. Removing the common factor exp(20t)
prevents interval growth from dominating the much slower changes of direction. -/
def igScale (t : ℝ) := Real.exp (20*t)/10^8
def igTime (i : ℕ) : ℝ := (i:ℝ)/100
abbrev IgBox := Fin 3 → QInterval
def IgMem (B : IgBox) (x : TailCoord) := ∀ i, encloses (B i) (x i)
def igInterval (l r : ℚ) : QInterval := ⟨(l,max l r),le_max_left ..⟩
def igTube (B : IgBox) : IgBox := fun i => boxAdd (B i) (igInterval (-12/100) (12/100))

def igFormula {A : Type*} (c : ℚ → A) (add mul : A → A → A) (m : A) (v : Fin 3 → A) : Fin 3 → A :=
  let x := v 0
  let y := v 1
  let j := v 2
  let p := mul m x
  ![add (add (mul (c (-623/2500)) x) (mul (c 4) y)) (mul (c 20) (mul p x)),
    add (mul (c (623/2500)) x) (add (mul (c 20) (mul p y))
      (mul (add (c (-121885/12500)) (mul (c (-10)) p)) (mul p x))),
    mul (mul (c 20) (mul (add (c 2) p) p)) j]

def igField (t : ℝ) (x : TailCoord) := igFormula (fun q => (q:ℝ)) (·+·) (·*·) (igScale t) x
def igSlopes (M : ℚ) (B : IgBox) : IgBox :=
  igFormula NonemptyInterval.pure boxAdd boxMul (igInterval 0 M) (igTube B)

theorem ig_slope_sound {M : ℚ} {B : IgBox} {x : TailCoord} {t : ℝ}
    (hm : encloses (igInterval 0 M) (igScale t)) (hx : IgMem (igTube B) x) :
    IgMem (igSlopes M B) (igField t x) := by
  intro i
  have c (q : ℚ) : encloses (NonemptyInterval.pure q) (q:ℝ) := ⟨le_rfl,le_rfl⟩
  have p := boxMul_sound hm (hx 0)
  fin_cases i
  · exact boxAdd_sound (boxAdd_sound (boxMul_sound (c _) (hx 0)) (boxMul_sound (c _) (hx 1)))
      (boxMul_sound (c _) (boxMul_sound p (hx 0)))
  · exact boxAdd_sound (boxMul_sound (c _) (hx 0)) (boxAdd_sound (boxMul_sound (c _) (boxMul_sound p (hx 1)))
      (boxMul_sound (boxAdd_sound (c _) (boxMul_sound (c _) p)) (boxMul_sound p (hx 0))))
  · exact boxMul_sound (boxMul_sound (c _) (boxMul_sound (boxAdd_sound (c _) p) p)) (hx 2)

theorem ig_scale_deriv (t : ℝ) : HasDerivAt igScale (20*igScale t) t := by
  convert ((((hasDerivAt_id t).const_mul 20).exp).div_const (10^8)) using 1
  simp [igScale]
  ring

theorem ig_unscale {t : ℝ} {S : Set ℝ} {u : ℝ → TailCoord}
    (du : HasDerivWithinAt u (igField t (u t)) S t) :
    HasDerivWithinAt (fun s => igScale s • u s) (-coldField (igScale t • u t)) S t := by
  convert (ig_scale_deriv t).hasDerivWithinAt.smul du using 1
  funext i
  fin_cases i <;> simp [coldField,igField,igFormula,diffusivity,gammaG,freshEnergy,Pi.smul_apply,
    smul_eq_mul,Matrix.cons_val_two] <;> ring

def igCheck (B C : IgBox) (M : ℚ) : Bool :=
  let D := igSlopes M B
  decide (∀ k : Fin 3, -12 ≤ (D k).fst ∧ (D k).snd ≤ 12 ∧
    (C k).fst ≤ (B k).fst+(D k).fst/100 ∧ (B k).snd+(D k).snd/100 ≤ (C k).snd)

private theorem field_smooth : ContDiff ℝ 1 (fun p : ℝ × TailCoord => igField p.1 p.2) := by
  apply contDiff_pi.mpr
  intro i
  have coord (i : Fin 3) : ContDiff ℝ 1 (fun p : ℝ × TailCoord => p.2 i) :=
    (contDiff_apply ℝ ℝ i).comp contDiff_snd
  have c (r : ℝ) : ContDiff ℝ 1 (fun _ : ℝ × TailCoord => r) := contDiff_const
  have m := (((c 20).mul contDiff_fst).exp).div_const (10^8)
  have p := m.mul (coord 0)
  fin_cases i
  · exact (((c _).mul (coord 0)).add ((c _).mul (coord 1))).add ((c _).mul (p.mul (coord 0)))
  · exact ((c _).mul (coord 0)).add (((c _).mul (p.mul (coord 1))).add
      (((c _).add ((c _).mul p)).mul (p.mul (coord 0))))
  · exact ((c _).mul (((c _).add p).mul p)).mul (coord 2)

theorem ig_step {i : ℕ} {B C : IgBox} {M : ℚ} (check : igCheck B C M=true)
    (scale : ∀ t ∈ Icc (igTime i) (igTime (i+1)), encloses (igInterval 0 M) (igScale t))
    {x : TailCoord} (start : IgMem B x) :
    ∃ u, u (igTime i)=x ∧ solvesOn igField u (igTime i) (igTime (i+1)) ∧
      (∀ t ∈ Icc (igTime i) (igTime (i+1)), IgMem (igTube B) (u t)) ∧ IgMem C (u (igTime (i+1))) := by
  let l := igTime i
  let r := igTime (i+1)
  have width : r-l=1/100 := by simp [l,r,igTime]; ring
  have lr : l ≤ r := by linarith only [width]
  let D := closedBall x (12/100)
  have tube {y : TailCoord} (hy : y ∈ D) : IgMem (igTube B) y := by
    intro k
    have dy := (dist_le_pi_dist y x k).trans (show dist y x ≤ 12/100 from hy)
    rw [Real.dist_eq, abs_le] at dy
    have h : encloses (igInterval (-12/100) (12/100)) (y k-x k) := by
      norm_num [encloses,igInterval] at ⊢; constructor <;> linarith only [dy.1,dy.2]
    simpa using boxAdd_sound (start k) h
  let P := (Icc l r) ×ˢ D
  have cp : IsCompact P := isCompact_Icc.prod (isCompact_closedBall ..)
  obtain ⟨K,hK⟩ := cp.exists_bound_of_continuousOn (field_smooth.continuous_fderiv (by norm_num)).continuousOn
  have lip := ((convex_Icc l r).prod (convex_closedBall x (12/100))).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun p (_ : p ∈ P) => (field_smooth.differentiable (by norm_num) p).hasFDerivAt.hasFDerivWithinAt)
    (fun p hp => (NNReal.coe_le_coe).mp ((hK p hp).trans (Real.le_coe_toNNReal _)))
  have checks : ∀ k : Fin 3, _ := of_decide_eq_true check
  let pb : PicardLindelof TailCoord := {
    toFun := igField, tMin := l, tMax := r, t₀ := ⟨l,le_rfl,lr⟩, x₀ := x,
    C := 12, R := 12/100, L := Real.toNNReal K,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,lr⟩, hR := by positivity,
      lipschitz := fun t ht => LipschitzOnWith.of_dist_le_mul (fun y hy z hz => by
        simpa [Prod.dist_eq,max_eq_right dist_nonneg] using lip.dist_le_mul (x := (t,y)) (y := (t,z)) ⟨ht,hy⟩ ⟨ht,hz⟩),
      cont := fun y _ => (field_smooth.continuous.comp (continuous_id.prodMk continuous_const)).continuousOn,
      norm_le := fun t ht y hy => by
        apply (pi_norm_le_iff_of_nonneg (by norm_num)).2
        intro k
        have b := ig_slope_sound (scale t ht) (tube hy) k
        have lo : (-12:ℝ) ≤ (igSlopes M B k).fst := by exact_mod_cast (checks k).1
        have up : ((igSlopes M B k).snd:ℝ) ≤ 12 := by exact_mod_cast (checks k).2.1
        exact abs_le.mpr ⟨lo.trans b.1,b.2.trans up⟩,
      C_mul_le_R := by change 12*max (r-l) (l-l) ≤ 12/100; norm_num [width] } }
  obtain ⟨u,init,ode,stay⟩ := picard_in_ball pb
  change u l=x at init
  change solvesOn igField u l r at ode
  have htube t (ht : t ∈ Icc l r) : IgMem (igTube B) (u t) := tube (stay t ht)
  refine ⟨u,init,ode,htube,?_⟩
  intro k
  let v t := u t k
  have dd t (ht : t ∈ Icc l r) : HasDerivWithinAt v (igField t (u t) k) (Icc l r) t :=
    hasDerivWithinAt_pi.mp (ode t ht) k
  have atD t (ht : t ∈ interior (Icc l r)) :=
    (dd t (interior_subset ht)).hasDerivAt (mem_interior_iff_mem_nhds.mp ht)
  have cont : ContinuousOn v (Icc l r) := fun t ht => (dd t ht).continuousWithinAt
  have dif : DifferentiableOn ℝ v (interior (Icc l r)) := fun t ht => (atD t ht).differentiableAt.differentiableWithinAt
  have bound t (ht : t ∈ interior (Icc l r)) := ig_slope_sound (scale t (interior_subset ht)) (htube t (interior_subset ht)) k
  have lo := (convex_Icc l r).mul_sub_le_image_sub_of_le_deriv cont dif
    (fun t ht => ((atD t ht).deriv ▸ (bound t ht).1)) l (left_mem_Icc.mpr lr) r (right_mem_Icc.mpr lr) lr
  have hi := (convex_Icc l r).image_sub_le_mul_sub_of_deriv_le cont dif
    (fun t ht => ((atD t ht).deriv ▸ (bound t ht).2)) l (left_mem_Icc.mpr lr) r (right_mem_Icc.mpr lr) lr
  simp only [width,v,init] at lo hi
  have a := Rat.cast_le (K := ℝ) |>.mpr (checks k).2.2.1
  have b := Rat.cast_le (K := ℝ) |>.mpr (checks k).2.2.2
  push_cast at a b
  exact ⟨by linarith only [a,lo,(start k).1],by linarith only [b,hi,(start k).2]⟩

end HopfSpec
