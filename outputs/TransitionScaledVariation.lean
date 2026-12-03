import TransitionQuarterFlow

noncomputable section
open Set Metric Asymptotics Filter
open scoped NNReal Topology
namespace HopfSpec.TransitionQuarter

/-- The quadratic-remainder proof of unit_flow_differential, using the actual
    growth constant of the rescaled vector field in its entrance condition. -/
theorem scaled_differential {F : ProfilePoint → ProfilePoint} {R : ℝ} {H K : ℝ≥0}
    {U : NodeEvolution} (init : ∀ x, U 0 x=x)
    (pair : ∀ t ∈ unitSegment, ∀ x y, ‖U t x-U t y‖ ≤ 71*‖x-y‖)
    (size : ∀ t ∈ unitSegment, ∀ x, ‖U t x‖ ≤ 71*‖x‖)
    (sol : ∀ x, 71*‖x‖ ≤ R → solvesOn (fun _ => F) (fun t => U t x) 0 1)
    (diff : ∀ x ∈ closedBall 0 R, DifferentiableAt ℝ F x)
    (bd : ∀ x ∈ closedBall 0 R, ‖fderiv ℝ F x‖ ≤ K)
    (lip : LipschitzOnWith H (fderiv ℝ F) (closedBall 0 R))
    (hK : (K:ℝ) ≤ 17) {x : ProfilePoint} (hx : 71*‖x‖ < R) :
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t ∈ unitSegment, HasFDerivAt (U t) (V t) x ∧ ‖V t‖ ≤ Real.exp (K*t)) ∧
      ∀ h, solvesOn (fun t y => fderiv ℝ F (U t x) y) (fun t => V t h) 0 1 := by
  have mem {y} (hy : 71*‖y‖ ≤ R) t (ht : t ∈ unitSegment) : U t y ∈ closedBall 0 R :=
    mem_closedBall_zero_iff.mpr ((size t ht y).trans hy)
  have ds := sol x hx.le
  have ct : ContinuousOn (fun t => fderiv ℝ F (U t x)) unitSegment :=
    lip.continuousOn.comp (fun t ht => (ds t ht).continuousWithinAt) (fun t ht => mem hx.le t ht)
  obtain ⟨V,v0,vb,dv⟩ := unit_linear_flow_bound K _ ct (fun t ht => bd _ (mem hx.le t ht))
  refine ⟨V,v0,?_,dv⟩
  intro t ht
  refine ⟨hasFDerivAt_iff_isLittleO_nhds_zero.mpr (isLittleO_iff.mpr ?_),vb t ht⟩
  intro ε he
  let C := Real.exp 17*((H:ℝ)*71^2)
  have small : ∀ᶠ h : ProfilePoint in 𝓝 0, 71*‖x+h‖ < R := by
    have c : Continuous (fun h : ProfilePoint => 71*‖x+h‖) := by fun_prop
    exact c.continuousAt (Iio_mem_nhds (by simpa using hx : 71*‖x+0‖ < R))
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
  have eb s (hs : s ∈ unitSegment) : ‖dz s‖ ≤ 17*‖z s‖+H*(71*‖h‖)^2 := by
    have q := quadratic_remainder_on (convex_closedBall _ _) diff lip (mem hx.le s hs) (mem hy.le s hs)
    have dd : ‖u s-w s‖ ≤ 71*‖h‖ := by simpa [u,w] using pair s hs (x+h) x
    have hq := q.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) dd 2) H.coe_nonneg)
    have e : dz s=A s (z s)+(F (u s)-F (w s)-A s (u s-w s)) := by
      simp only [dz,z,map_sub]; abel
    rw [e]
    exact (norm_add_le _ _).trans (add_le_add (((A s).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right ((bd _ (mem hx.le s hs)).trans hK) (norm_nonneg _))) hq)
  have r := unit_defect (K := 17) (by norm_num) (by positivity) dr eb ht
  have z0 : z 0=0 := by simp [z,u,w,init,v0]
  rw [z0,norm_zero,zero_add] at r
  exact r.trans ((show Real.exp 17*(H*(71*‖h‖)^2)=C*‖h‖*‖h‖ by dsimp [C]; ring) ▸
    (mul_le_mul_of_nonneg_right eh.le (norm_nonneg h)))

#print axioms scaled_differential
end HopfSpec.TransitionQuarter
