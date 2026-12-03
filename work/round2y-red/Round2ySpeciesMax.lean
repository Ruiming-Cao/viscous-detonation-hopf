import Round2qFlowBox
noncomputable section
open Set Filter Topology
namespace HopfSpec.SpeciesMax
open private barrier from Round2qFlowBox

private theorem barrier_on {f d : ℝ → ℝ} {s t b : ℝ} (st : s≤t)
    (df : ∀ x, HasDerivAt f (d x) x) (start : f s≤b)
    (sgn : ∀ x∈Ioo s t, b<f x → d x≤0) : f t≤b := by
  let g (u : ℝ) := f (s+u)
  have der (u : ℝ) : HasDerivAt g (d (s+u)) u := by
    simpa [g] using (df (s+u)).comp u ((hasDerivAt_const u s).add (hasDerivAt_id u))
  have v := barrier (H:=t-s) (f:=g) (df:=fun u => d (s+u)) (b:=b) (sub_nonneg.mpr st)
    (fun u _ => (der u).hasDerivWithinAt) (by simpa [g] using start)
    (fun u hu h => sgn (s+u) ⟨by linarith [hu.1],by linarith [hu.2]⟩ h)
    (t-s) (right_mem_Icc.mpr (sub_nonneg.mpr st))
  simpa [g] using v

theorem nonneg {z j a b : ℝ → ℝ}
    (dz : ∀ t, HasDerivAt z (a t*j t) t)
    (dj : ∀ t, HasDerivAt j (b t*z t-a t*j t) t)
    (ha : ∀ t, 0≤a t) (hb : ∀ t, 0≤b t)
    (left : Tendsto z atBot (𝓝 0)) (right : Tendsto z atTop (𝓝 1)) :
    ∀ t, 0≤z t := by
  have cont : Continuous z := continuous_iff_continuousAt.mpr fun x => (dz x).continuousAt
  have good (s : ℝ) (ns : z s<0) : 0<j s := by
    by_contra! js
    let c := z s/2
    have c1 : c < 1 := by dsimp [c]; linarith
    obtain ⟨p,hp⟩ := eventually_atTop.1 (right.eventually (Ioi_mem_nhds c1))
    let r := max s p
    let K := Icc s r ∩ z ⁻¹' Ici c
    have ck : IsCompact K := isCompact_Icc.inter_right (isClosed_Ici.preimage cont)
    have mem : r∈K := ⟨⟨le_max_left _ _,le_rfl⟩,(hp r (le_max_right _ _)).le⟩
    obtain ⟨u,hu,first⟩ := ck.exists_isMinOn ⟨_,mem⟩ continuousOn_id
    have zu : c≤z u := hu.2
    have su : s≤u := hu.1.1
    have neg (x : ℝ) (sx : s≤x) (xu : x<u) : z x<0 := by
      have h : z x<c := lt_of_not_ge (fun bad => (not_le.mpr xu) (first
        (show x∈K from ⟨⟨sx,xu.le.trans hu.1.2⟩,bad⟩)))
      dsimp [c] at h
      linarith
    have jj (x : ℝ) (sx : s≤x) (xu : x≤u) : j x≤0 := by
      apply barrier_on sx dj js
      intro y hy jy
      exact sub_nonpos.mpr ((mul_nonpos_of_nonneg_of_nonpos (hb y)
        (neg y hy.1.le (hy.2.trans_le xu)).le).trans (mul_nonneg (ha y) jy.le))
    have zs : z u≤z s := by
      apply barrier_on su dz le_rfl
      intro x hx _
      exact mul_nonpos_of_nonneg_of_nonpos (ha x) (jj x hx.1.le hx.2.le)
    dsimp [c] at zu
    linarith
  intro t
  by_contra! h
  obtain ⟨p,hp⟩ := eventually_atBot.1 (left.eventually (Ioi_mem_nhds h))
  let s := min t p
  have hs : z t<z s := hp s (min_le_right _ _)
  let B := max 0 (-z s)
  have f (x : ℝ) : HasDerivAt (fun y => -z y) (-(a x*j x)) x := (dz x).neg
  have zz := barrier_on (min_le_left t p) f (le_max_right 0 (-z s)) (by
    intro x _ ex
    have nx : z x<0 := by linarith [le_max_left (0:ℝ) (-z s)]
    exact neg_nonpos.mpr (mul_nonneg (ha x) (good x nx).le))
  exact (not_le.mpr (max_lt (by linarith) (by linarith))) zz

private theorem nonneg_from_left {f d : ℝ → ℝ} (df : ∀ x, HasDerivAt f (d x) x)
    (left : Tendsto f atBot (𝓝 0)) (sgn : ∀ x, f x < 0 → 0 ≤ d x) (t : ℝ) : 0 ≤ f t := by
  by_contra! h
  obtain ⟨p,hp⟩ := eventually_atBot.1 (left.eventually (Ioi_mem_nhds h))
  let s := min t p
  have hs : f t<f s := hp s (min_le_right _ _)
  have negd (x : ℝ) : HasDerivAt (fun y => -f y) (-(d x)) x := (df x).neg
  have zz := barrier_on (min_le_left t p) negd (le_max_right 0 (-f s)) (by
    intro x _ ex
    exact neg_nonpos.mpr (sgn x (by linarith [le_max_left (0:ℝ) (-f s)])))
  exact (not_le.mpr (max_lt (by linarith) (by linarith))) zz

theorem physical {A : ℝ} (hA : 0 ≤ A) {W : ℝ → ProfilePoint}
    (ode : ∀ t, HasDerivAt W (profileField A (W t)) t)
    (left : Tendsto W atBot (𝓝 burntPoint)) (right : Tendsto W atTop (𝓝 freshPoint)) :
    (∀ t, 0 ≤ W t 2 ∧ 0 ≤ W t 3 ∧ W t 2 + W t 3 ≤ 1) ∧
    Monotone (fun t => W t 2) ∧ Monotone (fun t => W t 2 + W t 3) := by
  let a := fun t => (W t 0)^2 / diffusivity
  let b := fun t => rate A * ignition A (W t 1)
  have ha t : 0 ≤ a t := div_nonneg (sq_nonneg _) (by norm_num [diffusivity])
  have hb t : 0 ≤ b t := by
    apply mul_nonneg (rate_pos hA).le
    unfold ignition; split <;> positivity
  have dz t : HasDerivAt (fun s => W s 2) (a t * W t 3) t := by
    have d := hasDerivAt_pi.mp (ode t) 2
    change HasDerivAt _ ((W t 0)^2*W t 3/diffusivity) t at d
    convert d using 1
    dsimp only [a]
    ring
  have dj t : HasDerivAt (fun s => W s 3) (b t*W t 2-a t*W t 3) t := by
    have d := hasDerivAt_pi.mp (ode t) 3
    change HasDerivAt _ (consumption A (liftProfilePoint (W t))-(W t 0)^2*W t 3/diffusivity) t at d
    simpa [consumption,internal,liftProfilePoint,b,a,div_mul_eq_mul_div] using d
  have zl : Tendsto (fun t => W t 2) atBot (𝓝 0) := (continuous_apply 2).continuousAt.tendsto.comp left
  have jl : Tendsto (fun t => W t 3) atBot (𝓝 0) := (continuous_apply 3).continuousAt.tendsto.comp left
  have zr : Tendsto (fun t => W t 2) atTop (𝓝 1) := (continuous_apply 2).continuousAt.tendsto.comp right
  have jr : Tendsto (fun t => W t 3) atTop (𝓝 0) := (continuous_apply 3).continuousAt.tendsto.comp right
  have zpos := nonneg dz dj ha hb zl zr
  have jpos := nonneg_from_left dj jl fun x hx => sub_nonneg.mpr
    ((mul_nonpos_of_nonneg_of_nonpos (ha x) hx.le).trans (mul_nonneg (hb x) (zpos x)))
  have mz : Monotone (fun t => W t 2) := monotone_of_deriv_nonneg (fun x => (dz x).differentiableAt)
    (fun x => (dz x).deriv.symm ▸ mul_nonneg (ha x) (jpos x))
  have dw t : HasDerivAt (fun s => W s 2+W s 3) (b t*W t 2) t := by
    convert (dz t).add (dj t) using 1
    ring
  have mw : Monotone (fun t => W t 2 + W t 3) := monotone_of_deriv_nonneg
    (fun x => (dw x).differentiableAt) (fun x => (dw x).deriv.symm ▸ mul_nonneg (hb x) (zpos x))
  have wr : Tendsto (fun t => W t 2+W t 3) atTop (𝓝 1) := by simpa using zr.add jr
  refine ⟨fun t => ⟨zpos t,jpos t,?_⟩,mz,mw⟩
  by_contra! bad
  obtain ⟨p,hp⟩ := eventually_atTop.1 (wr.eventually (Iio_mem_nhds bad))
  exact (not_lt_of_ge (mw (le_max_left t p))) (hp (max t p) (le_max_right _ _))

end HopfSpec.SpeciesMax
