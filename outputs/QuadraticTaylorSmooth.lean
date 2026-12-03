import QuadraticMovingField
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

noncomputable section
open Set
open scoped ContDiff
namespace HopfSpec.MovingField
open MovingChart

/-- Bootstrap on the closed substep, including its two one-sided endpoints. -/
theorem smooth_solution {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : E → E} {x : ℝ → E} {h : ℝ} (hh : 0 < h)
    (ode : ∀ s ∈ Icc 0 h, HasDerivWithinAt x (F (x s)) (Icc 0 h) s)
    (smooth : ∀ s ∈ Icc 0 h, ContDiffAt ℝ ∞ F (x s)) :
    ContDiffOn ℝ ∞ x (Icc 0 h) := by
  have u := uniqueDiffOn_Icc hh
  have d : DifferentiableOn ℝ x (Icc 0 h) := fun t ht => (ode t ht).differentiableWithinAt
  apply contDiffOn_infty.mpr
  intro n
  induction n with
  | zero => simpa only [Nat.cast_zero,contDiffOn_zero] using d.continuousOn
  | succ n ih =>
    rw [Nat.cast_succ,contDiffOn_succ_iff_derivWithin u]
    refine ⟨d,fun hn => (WithTop.coe_ne_top hn).elim,?_⟩
    have c : ContDiffOn ℝ n (F ∘ x) (Icc 0 h) := fun t ht =>
      ((smooth t ht).of_le (WithTop.coe_le_coe.mpr (le_top (a:=(n:ℕ∞))))).comp_contDiffWithinAt t (ih t ht)
    exact c.congr fun t ht => (ode t ht).derivWithin (u t ht)

theorem rhs_smooth {x : ProfilePoint} (hg : 0 < gap x) : ContDiffAt ℝ ∞ rhs x := by
  have nz : zndTemperature 0+x 1-ignitionTemp ≠ 0 := hg.ne'
  have coord (i : Fin 4) : ContDiffAt ℝ ∞ (fun z : ProfilePoint => z i) x :=
    (contDiff_apply ℝ ℝ i).contDiffAt
  apply contDiffAt_pi.mpr
  intro i
  fin_cases i <;> simp [rhs,energy,burn,gap]
  all_goals
    repeat' first
      | exact coord _
      | exact contDiffAt_const
      | exact nz
      | apply ContDiffAt.add
      | apply ContDiffAt.sub
      | apply ContDiffAt.neg
      | apply ContDiffAt.mul
      | apply ContDiffAt.pow
      | apply ContDiffAt.div_const
      | apply ContDiffAt.exp
      | apply ContDiffAt.inv

/-- Directions are stored as four columns; each column is a ProfilePoint. -/
abbrev Variations := ProfilePoint × (Fin 4 → ProfilePoint)

def variationalField (s : Variations) : Variations :=
  (rhs s.1,fun j => tangent s.1 (s.2 j))

theorem variation_smooth {x : Variations} (hg : 0 < gap x.1) :
    ContDiffAt ℝ ∞ variationalField x := by
  have nz : zndTemperature 0+x.1 1-ignitionTemp ≠ 0 := hg.ne'
  have coord (i : Fin 4) : ContDiffAt ℝ ∞ (fun z : Variations => z.1 i) x :=
    (contDiff_apply ℝ ℝ i).contDiffAt.comp x contDiffAt_fst
  have col (j i : Fin 4) : ContDiffAt ℝ ∞ (fun z : Variations => z.2 j i) x :=
    (contDiff_apply ℝ ℝ i).contDiffAt.comp x
      ((contDiff_apply ℝ ProfilePoint j).contDiffAt.comp x contDiffAt_snd)
  apply ContDiffAt.prodMk
  · exact (rhs_smooth hg).comp x contDiffAt_fst
  · apply contDiffAt_pi.mpr
    intro j
    apply contDiffAt_pi.mpr
    intro i
    fin_cases i <;> simp [tangent,energy,burn,gap]
    all_goals
      repeat' first
        | exact coord _
        | exact col _ _
        | exact contDiffAt_const
        | exact nz
        | exact pow_ne_zero _ nz
        | apply ContDiffAt.add
        | apply ContDiffAt.sub
        | apply ContDiffAt.neg
        | apply ContDiffAt.mul
        | apply ContDiffAt.pow
        | apply ContDiffAt.exp
        | apply ContDiffAt.inv

theorem physical_solution_smooth {x : ℝ → ProfilePoint} {h : ℝ} (hh : 0<h)
    (ode : ∀ t∈Icc 0 h, HasDerivWithinAt x (baseField (x t)) (Icc 0 h) t)
    (domain : ∀ t∈Icc 0 h, 0<volume (x t) ∧ 0<gap (x t)) :
    ContDiffOn ℝ ∞ x (Icc 0 h) := by
  apply smooth_solution (F:=rhs) hh
  · intro t ht
    rw [rhs_physical (domain t ht).1 (domain t ht).2]
    exact ode t ht
  · exact fun t ht => rhs_smooth (domain t ht).2

theorem variational_solution_smooth {y : ℝ → Variations} {h : ℝ} (hh : 0<h)
    (ode : ∀ t∈Icc 0 h, HasDerivWithinAt y (variationalField (y t)) (Icc 0 h) t)
    (domain : ∀ t∈Icc 0 h, 0<gap (y t).1) :
    ContDiffOn ℝ ∞ y (Icc 0 h) :=
  smooth_solution hh ode fun t ht => variation_smooth (domain t ht)

#print axioms physical_solution_smooth
#print axioms variational_solution_smooth
end HopfSpec.MovingField
