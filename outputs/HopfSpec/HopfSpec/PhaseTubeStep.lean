import HopfSpec.PhaseTubeField

noncomputable section
open Set Metric
namespace HopfSpec.PhaseTube

private theorem smooth_val (q : Poly) : ContDiff ℝ 1 (val q) := by
  induction q with
  | nil => exact contDiff_const
  | cons a q ih => exact contDiff_const.add (contDiff_id.mul ih)

private theorem smooth_actual : ContDiff ℝ 1 actual := by
  have X (i : Fin 4) : ContDiff ℝ 1 (fun u : ProfilePoint => u i) := contDiff_apply ℝ ℝ i
  have C (r : ℝ) : ContDiff ℝ 1 (fun _ : ProfilePoint => r) := contDiff_const
  have Ig : ContDiff ℝ 1 (ignition leftParam) :=
    (ignition_all_smooth (by norm_num [leftParam])).of_le (by norm_num)
  have q : ContDiff ℝ 1 chem :=
    (((C _).mul (Ig.comp ((C _).add (X 1)))).mul (((C 1).add ((X 3).div_const 10)).sub (X 2)))
  have g : ContDiff ℝ 1 core := by
    apply contDiff_pi.mpr; intro i; fin_cases i
    · exact ((((C _).mul (X 0)).add ((C _).mul (X 1))).add (((C _).mul (X 0)).mul (X 0)))
    · exact (((C 1).add (X 0)).mul (((((C _).mul (X 1)).add ((C _).mul (X 0))).sub
        (((C _).mul (X 0)).mul (X 0))).add ((C _).mul (X 3))))
    · exact (((C _).mul (((C 1).add (X 0)).pow 2)).mul (X 2))
    · exact C 0
  apply g.add
  apply contDiff_pi.mpr; intro i; fin_cases i
  · exact C 0
  · exact C 0
  · exact q.neg
  · exact (C _).mul q

/-- Starting anywhere in a row's entry ball produces an exact solution on the
entire closed row. The error estimate holds at every normalized time. -/
theorem exact_step {d : Row} (hc : checked d=true) {x : ProfilePoint}
    (hx : ‖x-path d 0‖ ≤ ((d.entry:ℚ)/den:ℚ)) :
    ∃ u : ℝ → ProfilePoint, u 0=x ∧
      solvesOn (fun _ y => (d.invStep:ℝ)⁻¹ • actual y) u 0 1 ∧
      ∀ t ∈ Icc (0:ℝ) 1, ‖u t-path d t‖ ≤ (rQ d:ℝ) := by
  obtain ⟨hH,he,hr,_,hbud⟩ := of_decide_eq_true hc
  let H : ℝ := d.invStep
  have pos : 0<H := by dsimp [H]; exact_mod_cast hH
  let z := x-path d 0
  let E : ℝ := ((d.entry:ℚ)/den:ℚ)
  let R := (rQ d:ℝ)-E
  have hR : 0≤R := by
    apply sub_nonneg.mpr; apply Rat.cast_le.mpr
    exact div_le_div_of_nonneg_right (by exact_mod_cast hr) (by norm_num [den])
  let B := closedBall z R
  let F (t : ℝ) (w : ProfilePoint) := H⁻¹ • actual (w+path d t)-velocity d t
  have smoothP : ContDiff ℝ 1 (path d) := contDiff_pi.mpr (fun i => (smooth_val _).div_const _)
  have smoothV : ContDiff ℝ 1 (velocity d) := contDiff_pi.mpr (fun i => (smooth_val _).div_const _)
  have smooth : ContDiff ℝ 1 (fun t : ℝ × ProfilePoint => F t.1 t.2) :=
    (contDiff_const.smul (smooth_actual.comp (contDiff_snd.add (smoothP.comp contDiff_fst)))).sub
      (smoothV.comp contDiff_fst)
  let P := (Icc (0:ℝ) 1) ×ˢ B
  have cp : IsCompact P := isCompact_Icc.prod (isCompact_closedBall ..)
  obtain ⟨K,hK⟩ := cp.exists_bound_of_continuousOn (smooth.continuous_fderiv (by norm_num)).continuousOn
  have lip := ((convex_Icc (0:ℝ) 1).prod (convex_closedBall z R)).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun p (_ : p ∈ P) => (smooth.differentiable (by norm_num) p).hasFDerivAt.hasFDerivWithinAt)
    (fun p hp => (NNReal.coe_le_coe).mp ((hK p hp).trans (Real.le_coe_toNNReal _)))
  have tube {w : ProfilePoint} (hw : w ∈ B) : ‖w‖≤(rQ d:ℝ) := by
    have d0 : ‖w-z‖≤R := hw
    have tri := norm_add_le (w-z) z
    rw [sub_add_cancel] at tri
    change ‖z‖≤E at hx
    dsimp [R] at d0
    linarith only [tri,hx,d0]
  have speed {t : ℝ} (ht : t ∈ Icc 0 1) {w : ProfilePoint} (hw : w ∈ B) :
      ‖F t w‖≤(speedQ d:ℝ)/H := by
    have b := budget_field hc ht (u := w+path d t) (by simpa using tube hw)
    have eqn : F t w=H⁻¹ • (actual (w+path d t)-H • velocity d t) := by
      simp [F,smul_sub,smul_smul,pos.ne']
    rw [eqn,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr pos),div_eq_inv_mul]
    exact mul_le_mul_of_nonneg_left b (inv_nonneg.mpr pos.le)
  have budget : (speedQ d:ℝ)/H≤R := by
    have b := Rat.cast_le (K := ℝ) |>.mpr hbud
    push_cast at b
    dsimp [R,E,H]; push_cast; linarith only [b]
  have nonneg := (norm_nonneg _).trans (speed (left_mem_Icc.mpr (by norm_num : (0:ℝ)≤1))
    (mem_closedBall_self hR))
  let pb : PicardLindelof ProfilePoint := {
    toFun := F, tMin := 0, tMax := 1, t₀ := ⟨0,le_rfl,by norm_num⟩, x₀ := z,
    C := ⟨(speedQ d:ℝ)/H,nonneg⟩, R := ⟨R,hR⟩, L := Real.toNNReal K,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,by norm_num⟩, hR := hR,
      lipschitz := fun t ht => LipschitzOnWith.of_dist_le_mul (fun y hy w hw => by
        simpa [Prod.dist_eq,max_eq_right dist_nonneg] using lip.dist_le_mul (x := (t,y)) (y := (t,w)) ⟨ht,hy⟩ ⟨ht,hw⟩),
      cont := fun y _ => (smooth.continuous.comp (continuous_id.prodMk continuous_const)).continuousOn,
      norm_le := fun _ ht _ hy => speed ht hy,
      C_mul_le_R := by change (speedQ d:ℝ)/H*max (1-0) (0-0) ≤ R; simpa using budget } }
  obtain ⟨w,init,ode,stay⟩ := picard_in_ball pb
  change w 0=z at init
  refine ⟨fun t => w t+path d t,by simp [init,z],?_,?_⟩
  · intro t ht
    have dw : HasDerivWithinAt w (F t (w t)) (Icc 0 1) t := ode t ht
    simpa [F] using dw.add (path_deriv d t).hasDerivWithinAt
  · intro t ht; simpa using tube (stay t ht)

end HopfSpec.PhaseTube
