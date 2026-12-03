import HopfSpec.UnitFlow
noncomputable section
open Set Metric Filter Asymptotics
open scoped Topology NNReal
namespace HopfSpec

abbrev StateOperator := ProfilePoint →L[ℝ] ProfilePoint

/-- Fundamental solution of a continuous time-dependent linear equation. -/
theorem unit_linear_flow_bound (K : ℝ≥0) (A : ℝ → StateOperator) (ct : ContinuousOn A unitSegment)
    (bd : ∀ t ∈ unitSegment, ‖A t‖ ≤ K) :
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t ∈ unitSegment, ‖V t‖ ≤ Real.exp (K*t)) ∧
      ∀ h, solvesOn (fun t y => A t y) (fun t => V t h) 0 1 := by
  classical
  have lip t (ht : t ∈ unitSegment) : LipschitzWith K (A t) :=
    (A t).lipschitz.weaken (NNReal.coe_le_coe.mp (bd t ht))
  have ex (h : ProfilePoint) : ∃ u, u 0=h ∧ solvesOn (fun t y => A t y) u 0 1 ∧
      ∀ t ∈ unitSegment, ‖u t‖ ≤ Real.exp (K*t)*‖h‖ := by
    obtain ⟨U,init,_,b,eqn⟩ := unit_flow (F := fun t y => A t y) (K := K)
      (R := Real.exp K*‖h‖) (by positivity) (fun t ht => (lip t ht).lipschitzOnWith)
      (fun x _ => ct.clm_apply continuousOn_const) (fun t _ => map_zero _)
    refine ⟨fun t => U t h,init h,eqn h (by norm_num),?_⟩
    exact fun t ht => b t ht h
  choose u init sol bound using ex
  have uniq {x y : ℝ → ProfilePoint} (dx : solvesOn (fun t v => A t v) x 0 1)
      (dy : solvesOn (fun t v => A t v) y 0 1) (ini : x 0=y 0) : EqOn x y unitSegment :=
    ODE_solution_unique_of_mem_Icc_right (s := fun _ => univ)
      (fun t ht => (lip t (Ico_subset_Icc_self ht)).lipschitzOnWith)
      (fun t ht => (dx t ht).continuousWithinAt)
      (fun t ht => (dx t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
      (fun _ _ => mem_univ _) (fun t ht => (dy t ht).continuousWithinAt)
      (fun t ht => (dy t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
      (fun _ _ => mem_univ _) ini
  let v (t : ℝ) (ht : t ∈ unitSegment) : StateOperator :=
    LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
      toFun := fun h => u h t
      map_add' := fun h k => uniq (sol (h+k))
        (show solvesOn _ (fun s => u h s+u k s) 0 1 from fun s hs => by
          simpa only [map_add] using (sol h s hs).add (sol k s hs)) (by simp [init]) ht
      map_smul' := fun c h => uniq (sol (c • h))
        (show solvesOn _ (fun s => c • u h s) 0 1 from fun s hs => by
          simpa only [map_smul] using (sol h s hs).const_smul c) (by simp [init]) ht }
  let V t := if ht : t ∈ unitSegment then v t ht else 0
  have ev {t} (ht : t ∈ unitSegment) h : V t h=u h t := by simp only [V,dif_pos ht]; rfl
  refine ⟨V,?_,?_,?_⟩
  · ext h i
    rw [ev (left_mem_Icc.mpr zero_le_one),init]; rfl
  · intro t ht
    exact ContinuousLinearMap.opNorm_le_bound _ (Real.exp_pos _).le (fun h => ev ht h ▸ bound h t ht)
  · intro h t ht
    change HasDerivWithinAt (fun s => V s h) (A t (V t h)) unitSegment t
    rw [ev ht]
    exact (sol h t ht).congr_of_mem (fun s hs => ev hs h) ht

theorem unit_linear_flow (A : ℝ → StateOperator) (ct : ContinuousOn A unitSegment)
    (bd : ∀ t ∈ unitSegment, ‖A t‖ ≤ 17) :
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t ∈ unitSegment, ‖V t‖ ≤ Real.exp (17*t)) ∧
      ∀ h, solvesOn (fun t y => A t y) (fun t => V t h) 0 1 :=
  unit_linear_flow_bound 17 A ct bd

theorem quadratic_remainder_on {F : ProfilePoint → ProfilePoint} {S : Set ProfilePoint} {H : ℝ≥0}
    (conv : Convex ℝ S) (diff : ∀ x ∈ S, DifferentiableAt ℝ F x)
    (lip : LipschitzOnWith H (fderiv ℝ F) S)
    {x y : ProfilePoint} (hx : x ∈ S) (hy : y ∈ S) :
    ‖F y-F x-fderiv ℝ F x (y-x)‖ ≤ H*‖y-x‖^2 := by
  let g (s : ℝ) := x+s • (y-x)
  have g0 : g 0=x := by simp [g]
  have g1 : g 1=y := by simp [g]
  have gm s (hs : s ∈ unitSegment) : g s ∈ S := by
    have e : g s=(1-s) • x+s • y := by simp [g,sub_smul,smul_sub]; abel
    rw [e]; exact conv hx hy (sub_nonneg.mpr hs.2) hs.1 (by ring)
  have dg s : HasDerivAt g (y-x) s := by simpa [g] using (((hasDerivAt_id s).smul_const (y-x)).const_add x)
  let B s := fderiv ℝ F (g s)-fderiv ℝ F x
  let f s := F (g s)-s • fderiv ℝ F x (y-x)
  have d s (hs : s ∈ unitSegment) : HasDerivWithinAt f (B s (y-x)) unitSegment s := by
    simpa only [f,B,ContinuousLinearMap.sub_apply,id_eq,one_smul] using
      (((diff _ (gm s hs)).hasFDerivAt.comp_hasDerivAt s (dg s)).sub
        ((hasDerivAt_id s).smul_const (fderiv ℝ F x (y-x)))).hasDerivWithinAt (s := unitSegment)
  have b s (hs : s ∈ unitSegment) : ‖B s (y-x)‖ ≤ H*‖y-x‖^2 := by
    have c := lip.dist_le_mul _ (gm s hs) x hx
    rw [dist_eq_norm,dist_eq_norm] at c
    have h : ‖g s-x‖ ≤ ‖y-x‖ := by simp [g,norm_smul,Real.norm_eq_abs,abs_of_nonneg hs.1,mul_le_of_le_one_left (norm_nonneg _) hs.2]
    refine ((B s).le_opNorm _).trans ((mul_le_mul_of_nonneg_right
      (c.trans (mul_le_mul_of_nonneg_left h H.coe_nonneg)) (norm_nonneg _)).trans_eq (by ring))
  have h := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le d b
    (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)
  simpa [f,g0,g1,sub_right_comm] using h

/-- The fundamental matrix differentiates the actual solution map. The
quadratic Taylor defect is integrated uniformly over the whole segment. -/
theorem unit_flow_differential {F : ProfilePoint → ProfilePoint} {R : ℝ} {H : ℝ≥0}
    {U : ℝ → ProfilePoint → ProfilePoint} (init : ∀ x, U 0 x=x)
    (pair : ∀ t ∈ unitSegment, ∀ x y, ‖U t x-U t y‖ ≤ Real.exp (17*t)*‖x-y‖)
    (size : ∀ t ∈ unitSegment, ∀ x, ‖U t x‖ ≤ Real.exp (17*t)*‖x‖)
    (sol : ∀ x, Real.exp 17*‖x‖ ≤ R → solvesOn (fun _ => F) (fun t => U t x) 0 1)
    (diff : ∀ x ∈ closedBall 0 R, DifferentiableAt ℝ F x)
    (bd : ∀ x ∈ closedBall 0 R, ‖fderiv ℝ F x‖ ≤ 17)
    (lip : LipschitzOnWith H (fderiv ℝ F) (closedBall 0 R))
    {x : ProfilePoint} (hx : Real.exp 17*‖x‖ < R) :
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t ∈ unitSegment, HasFDerivAt (U t) (V t) x ∧ ‖V t‖ ≤ Real.exp (17*t)) ∧
      ∀ h, solvesOn (fun t y => fderiv ℝ F (U t x) y) (fun t => V t h) 0 1 := by
  have expbd t (ht : t ∈ unitSegment) : Real.exp (17*t) ≤ Real.exp 17 :=
    Real.exp_le_exp.mpr (by linarith only [ht.2])
  have mem {y} (hy : Real.exp 17*‖y‖ ≤ R) t (ht : t ∈ unitSegment) : U t y ∈ closedBall 0 R :=
    mem_closedBall_zero_iff.mpr ((size t ht y).trans ((mul_le_mul_of_nonneg_right (expbd t ht) (norm_nonneg _)).trans hy))
  have ds := sol x hx.le
  have ct : ContinuousOn (fun t => fderiv ℝ F (U t x)) unitSegment :=
    lip.continuousOn.comp (fun t ht => (ds t ht).continuousWithinAt) (fun t ht => mem hx.le t ht)
  obtain ⟨V,v0,vb,dv⟩ := unit_linear_flow _ ct (fun t ht => bd _ (mem hx.le t ht))
  refine ⟨V,v0,?_,dv⟩
  intro t ht
  refine ⟨hasFDerivAt_iff_isLittleO_nhds_zero.mpr (isLittleO_iff.mpr ?_),vb t ht⟩
  intro ε he
  let C := Real.exp 17*((H:ℝ)*(Real.exp 17)^2)
  have small : ∀ᶠ h : ProfilePoint in 𝓝 0, Real.exp 17*‖x+h‖ < R := by
    have c : Continuous (fun h : ProfilePoint => Real.exp 17*‖x+h‖) := by fun_prop
    exact c.continuousAt (Iio_mem_nhds (by simpa using hx : Real.exp 17*‖x+0‖ < R))
  have tiny : ∀ᶠ h : ProfilePoint in 𝓝 0, C*‖h‖ < ε := by
    have c : Continuous (fun h : ProfilePoint => C*‖h‖) := by fun_prop
    exact c.continuousAt (Iio_mem_nhds (by simpa using he : C*‖(0:ProfilePoint)‖ < ε))
  filter_upwards [small,tiny] with h hy eh
  let u s := U s (x+h)
  let w s := U s x
  let z s := (u s-w s)-V s h
  let A s := fderiv ℝ F (w s)
  let dz s := F (u s)-F (w s)-A s (V s h)
  have dr s (hs : s ∈ unitSegment) : HasDerivWithinAt z (dz s) unitSegment s :=
    (((sol _ hy.le) s hs).sub (ds s hs)).sub (dv h s hs)
  have eb s (hs : s ∈ unitSegment) : ‖dz s‖ ≤ 17*‖z s‖+H*(Real.exp 17*‖h‖)^2 := by
    have q := quadratic_remainder_on (convex_closedBall _ _) diff lip (mem hx.le s hs) (mem hy.le s hs)
    have dd : ‖u s-w s‖ ≤ Real.exp 17*‖h‖ := by
      simpa [u,w] using (pair s hs (x+h) x).trans (mul_le_mul_of_nonneg_right (expbd s hs) (norm_nonneg _))
    have hq := q.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) dd 2) H.coe_nonneg)
    have e : dz s=A s (z s)+(F (u s)-F (w s)-A s (u s-w s)) := by
      simp only [dz,z,map_sub]; abel
    rw [e]
    exact (norm_add_le _ _).trans (add_le_add (((A s).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (bd _ (mem hx.le s hs)) (norm_nonneg _))) hq)
  have r := unit_defect (K := 17) (by norm_num) (by positivity) dr eb ht
  have z0 : z 0=0 := by simp [z,u,w,init,v0]
  rw [z0,norm_zero,zero_add] at r
  exact r.trans ((show Real.exp 17*(H*(Real.exp 17*‖h‖)^2)=C*‖h‖*‖h‖ by dsimp [C]; ring) ▸
    (mul_le_mul_of_nonneg_right eh.le (norm_nonneg h)))

end HopfSpec
