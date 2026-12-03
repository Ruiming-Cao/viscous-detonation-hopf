import QuadraticBudgetCenters
import QuadraticBudgetChecked

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticBudget
open FrozenMatching TransitionNodes QuadraticTable LeftArc.WeightedBatch
open LeftArcNodes (dyadicMatrix)

theorem moments (q : Row) :
    moment 1 q ≤ 129*(rowWeight q:ℝ) ∧
    1000001^2*moment 2 q ≤ (694/1000)*(rowWeight q:ℝ) ∧
    1000001^3*moment 3 q ≤ (968/10^11)*(rowWeight q:ℝ) :=
  moment_bounds_of_pass q (budget_checked q)

private theorem abs_sum_polynomial (q : Row) (d : Arc → Fin 4 → ℝ) (a b c : ℝ)
    (hd : ∀ i k, |d i k| ≤ a*w i+b*(w i)^2+c*(w i)^3) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k| ≤
      a*moment 1 q + b*moment 2 q + c*moment 3 q := by
  calc
    _ ≤ ∑ i, ∑ k, |(entry q (source i k):ℝ)| * (a*w i+b*(w i)^2+c*(w i)^3) := by
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
      rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hd i k) (abs_nonneg _)
    _ = _ := by
      unfold moment
      simp only [Finset.mul_sum,←Finset.sum_add_distrib,pow_one]
      apply Finset.sum_congr rfl; intro i _
      apply Finset.sum_congr rfl; intro k _
      ring

theorem center_sum_le (q : Row) (d : Arc → Fin 4 → ℝ)
    (hd : ∀ i k,
      let x := center (initial i)
      let y := center (terminal i)
      |d i k| ≤ |(dyadicMatrix.mulVec x k+B.mulVec (tensor x x) k)-y k| +
        (564/10^15)*‖x‖+(1/1000)*‖x‖^2+40000*‖x‖^3) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k|/(rowWeight q:ℝ) ≤ 2/1000 := by
  have wp : 0 < (rowWeight q:ℝ) := by exact_mod_cast rowWeight_pos q
  apply (div_le_iff₀ wp).mpr
  have f (i : Arc) (k : Fin 4) :
      |d i k| ≤ ((570/10^15)*1000001)*w i + ((1/1000)*1000001^2)*(w i)^2 +
        (40000*1000001^3)*(w i)^3 := by
    have h := hd i k
    change |d i k| ≤ |reference (localArc i) k|+(564/10^15)*‖center (initial i)‖+
      (1/1000)*‖center (initial i)‖^2+40000*‖center (initial i)‖^3 at h
    have s := center_size i
    have s2 := pow_le_pow_left₀ (norm_nonneg _) s 2
    have s3 := pow_le_pow_left₀ (norm_nonneg _) s 3
    linarith only [h,reference_small i k,s,s2,s3]
  apply (abs_sum_polynomial q d _ _ _ f).trans
  obtain ⟨b1,b2,b3⟩ := moments q
  linarith only [b1,b2,b3,wp]

theorem derivative_sum_le (q : Row) (d : Arc → Fin 4 → ℝ)
    (hd : ∀ i k, |d i k| ≤ (138000000000*w i+9/10^12)*w i) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k|/(rowWeight q:ℝ) ≤ 96/1000 := by
  have wp : 0 < (rowWeight q:ℝ) := by exact_mod_cast rowWeight_pos q
  apply (div_le_iff₀ wp).mpr
  apply (abs_sum_polynomial q d (9/10^12) 138000000000 0 (fun i k =>
    (hd i k).trans_eq (by ring))).trans
  obtain ⟨b1,b2,_⟩ := moments q
  linarith only [b1,b2,wp]

#print axioms moments
#print axioms center_sum_le
#print axioms derivative_sum_le
end HopfSpec.QuadraticBudget
