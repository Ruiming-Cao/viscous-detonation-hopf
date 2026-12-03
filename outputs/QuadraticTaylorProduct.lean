import QuadraticMovingTaylor
import Mathlib.Algebra.BigOperators.NatAntidiagonal

noncomputable section
open Set Finset
open scoped ContDiff
namespace HopfSpec.MovingTaylor

private theorem coefficient_deriv {h : ℝ} (hh : 0 < h) {f : ℝ → ℝ}
    (hf : ContDiffOn ℝ ∞ f (Icc 0 h)) (n : ℕ) {t : ℝ} (ht : t ∈ Icc 0 h) :
    HasDerivWithinAt (coefficient f h n) (((n+1:ℝ)/h) * coefficient f h (n+1) t) (Icc 0 h) t := by
  have d := (hf.differentiableOn_iteratedDerivWithin (m:=n) (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top n)) (uniqueDiffOn_Icc hh) t ht).hasDerivWithinAt
  change HasDerivWithinAt (fun s => iteratedDerivWithin n f (Icc 0 h) s * h^n / (n.factorial:ℝ)) _ _ _
  convert (d.mul_const (h^n)).div_const (n.factorial:ℝ) using 1
  rw [coefficient,iteratedDerivWithin_succ,Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ,pow_succ]
  field_simp
  ring

private theorem convolution_succ (a b : ℕ → ℝ) (n : ℕ) :
    (∑ p ∈ antidiagonal n, (((p.1:ℝ)+1)*a (p.1+1)*b p.2 +
        a p.1*(((p.2:ℝ)+1)*b (p.2+1)))) =
      ((n:ℝ)+1)*∑ p ∈ antidiagonal (n+1), a p.1*b p.2 := by
  rw [Finset.mul_sum,Finset.sum_add_distrib]
  let x (p : ℕ × ℕ) := (p.1:ℝ)*a p.1*b p.2
  let y (p : ℕ × ℕ) := a p.1*((p.2:ℝ)*b p.2)
  have h₁ := Finset.Nat.sum_antidiagonal_succ (n:=n) (f:=x)
  have h₂ := Finset.Nat.sum_antidiagonal_succ' (n:=n) (f:=y)
  simp [x] at h₁
  simp [y] at h₂
  rw [← h₁,← h₂,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p hp
  have z : (p.1:ℝ)+p.2 = n+1 := by exact_mod_cast (Finset.mem_antidiagonal.mp hp)
  rw [← z]
  ring

/-- Exact normalized Leibniz rule in the same index order used in the stored solver. -/
theorem product_coefficient {h : ℝ} (hh : 0<h) {f g : ℝ → ℝ}
    (hf : ContDiffOn ℝ ∞ f (Icc 0 h)) (hg : ContDiffOn ℝ ∞ g (Icc 0 h))
    (n : ℕ) {t : ℝ} (ht : t ∈ Icc 0 h) :
    coefficient (fun s => f s*g s) h n t =
      ∑ k ∈ range (n+1), coefficient f h k t * coefficient g h (n-k) t := by
  rw [← Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => coefficient f h i t * coefficient g h j t) n]
  induction n generalizing t with
  | zero => simp [coefficient]
  | succ n ih =>
    let a := coefficient f h
    let b := coefficient g h
    let I := Icc 0 h
    have d (p : ℕ × ℕ) : HasDerivWithinAt (fun s => a p.1 s * b p.2 s)
        ((((p.1:ℝ)+1)/h * a (p.1+1) t)*b p.2 t +
          a p.1 t*(((p.2:ℝ)+1)/h * b (p.2+1) t)) I t :=
      (coefficient_deriv hh hf _ ht).mul (coefficient_deriv hh hg _ ht)
    have ds := HasDerivWithinAt.sum (u:=antidiagonal n) (fun p _ => d p)
    have du := ds.congr (fun s hs => ih hs) (ih ht)
    have uq := uniqueDiffOn_Icc hh t ht
    have same := du.derivWithin uq
    rw [(coefficient_deriv hh (hf.mul hg) n ht).derivWithin uq] at same
    have scaled := congrArg (fun z : ℝ => h*z) same
    dsimp only at scaled
    rw [Finset.mul_sum] at scaled
    have reduce (p : ℕ × ℕ) :
        h*((((p.1:ℝ)+1)/h*a (p.1+1) t)*b p.2 t +
          a p.1 t*(((p.2:ℝ)+1)/h*b (p.2+1) t)) =
        ((p.1:ℝ)+1)*a (p.1+1) t*b p.2 t+a p.1 t*(((p.2:ℝ)+1)*b (p.2+1) t) := by
      field_simp
    simp only [reduce] at scaled
    rw [convolution_succ (fun k => a k t) (fun k => b k t)] at scaled
    change coefficient (fun s => f s*g s) h (n+1) t = ∑ p ∈ antidiagonal (n+1), a p.1 t*b p.2 t
    apply mul_left_cancel₀ (show (n:ℝ)+1 ≠ 0 by positivity)
    convert scaled using 1
    field_simp

#print axioms product_coefficient
end HopfSpec.MovingTaylor
