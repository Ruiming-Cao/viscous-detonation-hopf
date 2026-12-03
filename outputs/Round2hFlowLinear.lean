import QuadraticAllQuarters
import HopfSpec.UnitVariation

noncomputable section
open Set Metric Filter Asymptotics
open scoped Topology NNReal
namespace HopfSpec.PhysicalFlow

def Valid (x : ProfilePoint) (u : ℝ → ProfilePoint) : Prop :=
  u 0=x ∧ solvesOn (fun _ => baseField) u 0 (1/4) ∧
    ∀ t∈Icc 0 (1/4), CoarseEuler.admissible (u t)

open Classical in
def trajectory (t : ℝ) (x : ProfilePoint) : ProfilePoint :=
  if h : ∃ u, Valid x u then h.choose t else x

theorem trajectory_of_solution {x : ProfilePoint} {u : ℝ → ProfilePoint}
    (hu : Valid x u) {t : ℝ} (ht : t∈Icc 0 (1/4)) : trajectory t x=u t := by
  have h : ∃ u, Valid x u := ⟨u,hu⟩
  simp only [trajectory,dif_pos h]
  obtain ⟨ini,du,au⟩ := h.choose_spec
  exact CoarseEuler.physical_unique (by norm_num) du hu.2.1 au hu.2.2 (ini.trans hu.1.symm) ht

theorem trajectory_valid {x : ProfilePoint} (h : ∃ u, Valid x u) :
    Valid x (fun t => trajectory t x) := by
  obtain ⟨u,hu⟩ := h
  have eqt := fun t (ht : t∈Icc (0:ℝ) (1/4)) => trajectory_of_solution hu ht
  refine ⟨(eqt 0 (by constructor <;> norm_num)).trans hu.1,?_,?_⟩
  · intro t ht
    dsimp only
    rw [eqt t ht]
    exact (hu.2.1 t ht).congr_of_mem eqt ht
  · intro t ht
    dsimp only
    rw [eqt t ht]
    exact hu.2.2 t ht

theorem moving_differential {F : ProfilePoint → ProfilePoint} {c : ℝ → ProfilePoint}
    {S : Set ProfilePoint} {K H : ℝ≥0} {R : ℝ} (kr : 1≤(K:ℝ)) (hr : 0<R)
    (cv : Convex ℝ S) (df : ∀ z∈S, DifferentiableAt ℝ F z)
    (bd : ∀ z∈S, ‖fderiv ℝ F z‖≤K) (lip : LipschitzOnWith H (fderiv ℝ F) S)
    (cc : ContinuousOn c unitSegment)
    (tube : ∀ t∈unitSegment, ∀ h : ProfilePoint, ‖h‖≤R → c t+h∈S) :
    ∃ (U : ℝ → ProfilePoint → ProfilePoint) (V : ℝ → StateOperator),
      (∀ h, U 0 h=h) ∧ (∀ t∈unitSegment, ∀ h, ‖U t h‖≤Real.exp K*‖h‖) ∧
      (∀ h, Real.exp K*‖h‖≤R → solvesOn (fun t z=>F (c t+z)-F (c t)) (fun t=>U t h) 0 1) ∧
      V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t∈unitSegment, HasFDerivAt (U t) (V t) 0) ∧
      ∀ h, solvesOn (fun t y => fderiv ℝ F (c t) y) (fun t=>V t h) 0 1 := by
  have mem t (ht : t∈unitSegment) : c t∈S := by simpa using tube t ht 0 (by simpa using hr.le)
  have fl := cv.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun z hz => (df z hz).hasFDerivAt.hasFDerivWithinAt)
    (fun z hz => NNReal.coe_le_coe.mp (bd z hz))
  have gl t (ht : t∈unitSegment) : LipschitzOnWith K
      (fun z => F (c t+z)-F (c t)) (closedBall 0 R) := by
    apply LipschitzOnWith.of_dist_le_mul
    intro a ha b hb
    simpa [dist_eq_norm] using fl.dist_le_mul _ (tube t ht a (mem_closedBall_zero_iff.mp ha))
      _ (tube t ht b (mem_closedBall_zero_iff.mp hb))
  obtain ⟨U,ini,_,sz,sol⟩ := unit_flow hr.le gl
    (fun z hz => (fl.continuousOn.comp (cc.add continuousOn_const)
      (fun t ht => tube t ht z (mem_closedBall_zero_iff.mp hz))).sub
      (fl.continuousOn.comp cc (fun t ht => mem t ht))) (fun t _ => by simp)
  have ub t (ht : t∈unitSegment) h : ‖U t h‖≤Real.exp K*‖h‖ :=
    (sz t ht h).trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr
      (mul_le_of_le_one_right K.coe_nonneg ht.2)) (norm_nonneg _))
  have uz t (ht : t∈unitSegment) : U t 0=0 := norm_le_zero_iff.mp (by simpa using ub t ht 0)
  obtain ⟨V,v0,_,dv⟩ := unit_linear_flow_bound K (fun t => fderiv ℝ F (c t))
    (lip.continuousOn.comp cc (fun t ht => mem t ht)) (fun t ht => bd _ (mem t ht))
  refine ⟨U,V,ini,ub,sol,v0,?_,dv⟩
  intro t ht
  apply hasFDerivAt_iff_isLittleO_nhds_zero.mpr
  apply isLittleO_iff.mpr
  intro ε he
  let C := Real.exp K*((H:ℝ)*(Real.exp K)^2)
  have small : ∀ᶠ h : ProfilePoint in 𝓝 0, Real.exp K*‖h‖ < R := by
    exact (show Continuous (fun h : ProfilePoint => Real.exp K*‖h‖) by fun_prop).continuousAt
      (Iio_mem_nhds (by simpa using hr : Real.exp K*‖(0:ProfilePoint)‖ < R))
  have tiny : ∀ᶠ h : ProfilePoint in 𝓝 0, C*‖h‖ < ε := by
    exact (show Continuous (fun h : ProfilePoint => C*‖h‖) by fun_prop).continuousAt
      (Iio_mem_nhds (by simpa using he : C*‖(0:ProfilePoint)‖ < ε))
  filter_upwards [small,tiny] with h hy eh
  let w s := U s h
  let A s := fderiv ℝ F (c s)
  let z s := w s - V s h
  let dz s := F (c s+w s)-F (c s)-A s (V s h)
  have dr s (hs : s∈unitSegment) : HasDerivWithinAt z (dz s) unitSegment s :=
    (sol h hy.le s hs).sub (dv h s hs)
  have eb s (hs : s∈unitSegment) : ‖dz s‖≤K*‖z s‖+H*(Real.exp K*‖h‖)^2 := by
    have q := quadratic_remainder_on cv df lip (mem s hs) (tube s hs (w s) ((ub s hs h).trans hy.le))
    simp only [add_sub_cancel_left] at q
    have hq := q.trans (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (norm_nonneg _) (ub s hs h) 2) H.coe_nonneg)
    have e : dz s=A s (z s)+(F (c s+w s)-F (c s)-A s (w s)) := by
      simp only [dz,z,map_sub]; abel
    rw [e]
    exact (norm_add_le _ _).trans (add_le_add (((A s).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (bd _ (mem s hs)) (norm_nonneg _))) hq)
  have r := unit_defect (K := K) kr (by positivity) dr eb ht
  have z0 : z 0=0 := by simp [z,w,ini,v0]
  rw [z0,norm_zero,zero_add] at r
  have b := r.trans ((show Real.exp K*(H*(Real.exp K*‖h‖)^2)=C*‖h‖*‖h‖ by dsimp [C]; ring) ▸
    (mul_le_mul_of_nonneg_right eh.le (norm_nonneg h)))
  simpa only [zero_add,uz t ht,sub_zero,z,w] using b

#print axioms trajectory_of_solution
#print axioms moving_differential
end HopfSpec.PhysicalFlow

