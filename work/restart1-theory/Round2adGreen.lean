import HopfSpec.PerronGraph
import Mathlib.Topology.Instances.RealVectorSpace

noncomputable section
open Set Filter Metric
open scoped Topology NNReal BoundedContinuousFunction
namespace HopfSpec.FrozenGreen

abbrev Curves := ℝ →ᵇ ProfilePoint
variable (c : ProfilePoint) (M : ℝ≥0) (h : ∀ i, 0 < |c i| ∧ 1 ≤ M * |c i|)

private def value (w : ProfilePoint × Curves) (t : ℝ) : ProfilePoint := fun i =>
  perronScalar (c i) (w.1 i) (fun s => w.2 s i) (max t 0)

private theorem force_bound (f : Curves) (s : ℝ) (i : Fin 4) : |f s i| ≤ ‖f‖ :=
  (norm_le_pi_norm _ i).trans (f.norm_coe_le_norm s)

include h in
private theorem value_bound (w : ProfilePoint × Curves) (t : ℝ) :
    ‖value c w t‖ ≤ ‖w.1‖ + M*‖w.2‖ := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have b := perronScalar_bound (p:=w.1 i) (abs_pos.mp (h i).1)
    ((continuous_apply i).comp w.2.continuous) (fun s _ => force_bound w.2 s i) (le_max_right t 0)
  have d : ‖w.2‖ / |c i| ≤ M*‖w.2‖ := (div_le_iff₀ (h i).1).mpr (by
    nlinarith only [mul_le_mul_of_nonneg_right (h i).2 (norm_nonneg w.2)])
  exact b.trans (add_le_add (norm_le_pi_norm w.1 i) d)

private def path (w : ProfilePoint × Curves) : Curves :=
  BoundedContinuousFunction.ofNormedAddCommGroup (value c w) (continuous_pi fun i =>
    (continuous_iff_continuousAt.mpr (fun t => (perronScalar_deriv (c i) (w.1 i)
      ((continuous_apply i).comp w.2.continuous) t).continuousAt)).comp (continuous_id.max continuous_const))
    _ (value_bound c M h w)

private theorem path_sub (x y : ProfilePoint × Curves) :
    path c M h (x-y)=path c M h x-path c M h y := by
  ext t i
  exact (perronScalar_sub (p:=x.1 i) (q:=y.1 i) (abs_pos.mp (h i).1)
    ((continuous_apply i).comp x.2.continuous) ((continuous_apply i).comp y.2.continuous)
    (fun s _ => force_bound x.2 s i) (fun s _ => force_bound y.2 s i) (max t 0)).symm

private theorem path_bound (x : ProfilePoint × Curves) :
    ‖path c M h x‖ ≤ ‖x.1‖ + M*‖x.2‖ :=
  (BoundedContinuousFunction.norm_le (by positivity)).mpr (value_bound c M h x)

def solver : (ProfilePoint × Curves) →L[ℝ] Curves := by
  let g : (ProfilePoint × Curves) →+ Curves := {
    toFun := path c M h
    map_zero' := by simpa only [sub_self] using path_sub c M h 0 0
    map_add' := fun x y => by
      have eq := path_sub c M h (x+y) y
      rw [add_sub_cancel_right] at eq
      exact (eq_add_of_sub_eq eq.symm) }
  apply g.toRealLinearMap
  apply (show LipschitzWith (1+M) g from ?_).continuous
  apply LipschitzWith.of_dist_le_mul
  intro x y
  rw [dist_eq_norm,←map_sub,dist_eq_norm]
  let z := x-y
  have b := path_bound c M h z
  have u : ‖z.1‖≤‖z‖ := le_max_left .. 
  have v : ‖z.2‖≤‖z‖ := le_max_right ..
  change ‖path c M h z‖ ≤ ((1+M:ℝ≥0):ℝ)*‖z‖
  push_cast
  calc _ ≤ ‖z‖+M*‖z‖ := b.trans (add_le_add u (mul_le_mul_of_nonneg_left v M.coe_nonneg))
       _ = _ := by ring

theorem solver_bound (p : ProfilePoint) (f : Curves) :
    ‖solver c M h (p,f)‖ ≤ ‖p‖+M*‖f‖ := path_bound c M h _

theorem solver_apply (p : ProfilePoint) (f : Curves) (t : ℝ) (i : Fin 4) :
    solver c M h (p,f) t i = perronScalar (c i) (p i) (fun s => f s i) (max t 0) := rfl

theorem solver_deriv (p : ProfilePoint) (f : Curves) {t : ℝ} (ht : 0≤t) :
    HasDerivWithinAt (solver c M h (p,f)) (fun i => c i*solver c M h (p,f) t i + f t i) (Ici 0) t := by
  apply hasDerivWithinAt_pi.mpr
  intro i
  rw [solver_apply,max_eq_left ht]
  exact (perronScalar_deriv (c i) (p i) ((continuous_apply i).comp f.continuous) t).hasDerivWithinAt.congr_of_mem
    (fun s hs => by rw [solver_apply,max_eq_left hs]; rfl) ht

theorem solver_initial (p : ProfilePoint) (f : Curves) (i : Fin 4) (hi : c i<0) :
    solver c M h (p,f) 0 i=p i := by rw [solver_apply,max_self,perronScalar_initial hi]

theorem solver_unique (p : ProfilePoint) (f : Curves) (u : ℝ → ProfilePoint) (B : ℝ)
    (bd : ∀ t≥0, ‖u t‖≤B)
    (ode : ∀ t≥0, ∀ i, HasDerivWithinAt (fun s => u s i) (c i*u t i+f t i) (Ici 0) t)
    (ini : ∀ i, c i<0 → u 0 i=p i) {t : ℝ} (ht : 0≤t) :
    u t=solver c M h (p,f) t := by
  funext i
  rw [solver_apply,max_eq_left ht]
  exact perronScalar_unique (abs_pos.mp (h i).1) ((continuous_apply i).comp f.continuous)
    (fun s _ => force_bound f s i) (fun s hs => ode s hs i)
    (fun s hs => (norm_le_pi_norm (u s) i).trans (bd s hs)) (ini i) t ht

#print axioms solver_bound
#print axioms solver_deriv
#print axioms solver_unique
end HopfSpec.FrozenGreen
