import TransitionBudgetCenters
import TransitionBudgetChecked
import TransitionBudget64Checked

noncomputable section
open scoped BigOperators
namespace HopfSpec.TransitionBudget
open FrozenMatching LeftArc.WeightedBatch TransitionNodes
open LeftArcNodes (dyadicMatrix)

def centerCost {n : ℕ} (h : n≤324) (C : ℝ) (q : Row) : ℝ :=
  ∑ i : Fin n, ∑ k : Fin 4,
    let x := center (base h i)
    let y := center (next h i)
    |(entry q (source h i k) : ℝ)| *
      (|dyadicMatrix.mulVec x k-y k|+(564/10^15)*‖x‖+C*‖x‖^2)

theorem center_sum_le {n : ℕ} (h : n≤324) (C : ℝ) (q : Row) (d : Fin n → Fin 4 → ℝ)
    (hd : ∀ i k,
      let x := center (base h i)
      let y := center (next h i)
      |d i k| ≤ |dyadicMatrix.mulVec x k-y k|+(564/10^15)*‖x‖+C*‖x‖^2) :
    |∑ i, ∑ k, (entry q (source h i k):ℝ)*d i k| ≤ centerCost h C q := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (hd i k) (abs_nonneg _)

theorem centerBudget {n g s : ℕ} (hn : n≤64) (q : Row) (C : ℝ) (hc : 0≤C)
    (pass : test q.val n g s = true) :
    centerCost (by omega : n≤324) C q ≤
      ((564/10^15)*1000001*g + (2+C)*(s/10^6))*(rowWeight q : ℝ) := by
  let h : n≤324 := by omega
  let a : ℝ := (564/10^15)*1000001
  let b : ℝ := (2+C)*1000001^2
  have mass (i : Fin n) (k : Fin 4) :
      let x := center (base h i)
      let y := center (next h i)
      let w := (nodeWeight (entrance h i) : ℝ)
      |dyadicMatrix.mulVec x k-y k|+(564/10^15)*‖x‖+C*‖x‖^2 ≤ a*w+b*w^2 := by
    dsimp only
    obtain ⟨size,jump⟩ := center_size_jump hn i
    have square := pow_le_pow_left₀ (norm_nonneg _) size 2
    have sqC := mul_le_mul_of_nonneg_left square (show 0≤2+C by linarith)
    have sc := mul_le_mul_of_nonneg_left size (by norm_num : (0:ℝ)≤564/10^15)
    dsimp [a,b]
    nlinarith only [jump k,sc,sqC]
  have spread : centerCost h C q ≤ a*moment h 1 q + b*moment h 2 q := by
    calc
      _ ≤ ∑ i : Fin n, ∑ k : Fin 4, |(entry q (source h i k):ℝ)| *
              (a*(nodeWeight (entrance h i):ℝ)+b*(nodeWeight (entrance h i):ℝ)^2) := by
            apply Finset.sum_le_sum; intro i _
            apply Finset.sum_le_sum; intro k _
            exact mul_le_mul_of_nonneg_left (mass i k) (abs_nonneg _)
      _ = _ := by
            unfold moment
            simp only [Finset.mul_sum,←Finset.sum_add_distrib,pow_one]
            apply Finset.sum_congr rfl; intro i _
            apply Finset.sum_congr rfl; intro k _
            ring
  have bounds := test_sound h q pass
  have h1 := mul_le_mul_of_nonneg_left bounds.1 (by norm_num [a] : 0≤a)
  have h2 := mul_le_mul_of_nonneg_left bounds.2 (show 0≤2+C by linarith)
  apply spread.trans
  dsimp [a,b] at *
  linarith only [h1,h2]

theorem budget32 (q : Row) : moment (n:=32) (by decide) 1 q ≤ 86*(rowWeight q:ℝ) ∧
    ∀ C : ℝ, 0≤C → centerCost (n:=32) (by decide) C q ≤
      ((564/10^15)*1000001*86 + (2+C)*(132/10^6))*(rowWeight q:ℝ) := by
  have both : test q.val 32 86 132 = true ∧ test q.val 48 129 747 = true := by
    simpa [rowPass] using budget_checked q
  have b := both.1
  exact ⟨(test_sound (by decide) q b).1,fun C hc => centerBudget (by decide) q C hc b⟩

theorem budget48 (q : Row) : moment (n:=48) (by decide) 1 q ≤ 129*(rowWeight q:ℝ) ∧
    ∀ C : ℝ, 0≤C → centerCost (n:=48) (by decide) C q ≤
      ((564/10^15)*1000001*129 + (2+C)*(747/10^6))*(rowWeight q:ℝ) := by
  have both : test q.val 32 86 132 = true ∧ test q.val 48 129 747 = true := by
    simpa [rowPass] using budget_checked q
  have b := both.2
  exact ⟨(test_sound (by decide) q b).1,fun C hc => centerBudget (by decide) q C hc b⟩

theorem budget64 (q : Row) : moment (n:=64) (by decide) 1 q ≤ 172*(rowWeight q:ℝ) ∧
    ∀ C : ℝ, 0≤C → centerCost (n:=64) (by decide) C q ≤
      ((564/10^15)*1000001*172 + (2+C)*(4142/10^6))*(rowWeight q:ℝ) := by
  have b := TransitionBudget64.budget_checked q
  exact ⟨(test_sound (by decide) q b).1,fun C hc => centerBudget (by decide) q C hc b⟩

theorem center_sum_64 (q : Row) (d : Fin 64 → Fin 4 → ℝ)
    (hd : ∀ i k,
      let x := center (base (by decide) i)
      let y := center (next (by decide) i)
      |d i k| ≤ |dyadicMatrix.mulVec x k-y k|+(564/10^15)*‖x‖+48*‖x‖^2) :
    |∑ i, ∑ k, (entry q (source (by decide) i k):ℝ)*d i k| / (rowWeight q:ℝ) ≤ 20720/100000 := by
  have wp : 0 < (rowWeight q:ℝ) := by exact_mod_cast rowWeight_pos q
  apply (div_le_iff₀ wp).mpr
  apply (center_sum_le (by decide) 48 q d hd).trans
  apply ((budget64 q).2 48 (by norm_num)).trans
  exact mul_le_mul_of_nonneg_right (by norm_num) wp.le

theorem derivative_sum_le (q : Row) (d : Fin 64 → Fin 4 → ℝ)
    (hd : ∀ i k, let w := (nodeWeight (entrance (by decide) i):ℝ)
      |d i k| ≤ (138000000000*w+9/10^12)*w) :
    |∑ i, ∑ k, (entry q (source (by decide) i k):ℝ)*d i k| / (rowWeight q:ℝ) ≤ 572/10^6 := by
  have wp : 0 < (rowWeight q:ℝ) := by exact_mod_cast rowWeight_pos q
  apply (div_le_iff₀ wp).mpr
  have both := test_sound (by decide : 64≤324) q (TransitionBudget64.budget_checked q)
  calc
    _ ≤ ∑ i : Fin 64, ∑ k : Fin 4, |(entry q (source (by decide) i k):ℝ)| *
        ((138000000000*(nodeWeight (entrance (by decide) i):ℝ)+9/10^12)*
          (nodeWeight (entrance (by decide) i):ℝ)) := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hd i k) (abs_nonneg _)
    _ = 138000000000*moment (n:=64) (by decide) 2 q + (9/10^12)*moment (n:=64) (by decide) 1 q := by
        unfold moment
        simp only [Finset.mul_sum,←Finset.sum_add_distrib,pow_one]
        apply Finset.sum_congr rfl; intro i _
        apply Finset.sum_congr rfl; intro k _
        ring
    _ ≤ _ := by
      obtain ⟨g,m⟩ := both
      norm_num at g m
      linarith only [g,m,wp]

#print axioms centerBudget
#print axioms center_sum_le
#print axioms budget32
#print axioms budget48
#print axioms budget64
#print axioms center_sum_64
#print axioms derivative_sum_le
end HopfSpec.TransitionBudget
