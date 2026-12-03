import Round2hTrace671
import MatchingRowArithmetic

open scoped BigOperators
namespace HopfSpec.Round2hTrace
open FrozenMatching
set_option exponentiation.threshold 1024
set_option maxRecDepth 32768

/-- Each archived row lists all low-order coefficient doubles, by component
    then by side then by order. Every entry encodes exact MPFR output. -/
def centerCoeffs : Array Nat := packed_f64_rows "../work/round2h-671-center-coeff.bin" 32 1584
def tangentCoeffs : Array Nat := packed_f64_rows "../work/round2h-671-variation-coeff.bin" 32 6480
def coeffCode (t : Array Nat) (p s k b : Nat) : Nat :=
  (t[s]! >>> (576*p*(2*k+b))) % 2^(576*p)
def digit (v n : Nat) : Nat := (v >>> (576*n)) % 2^576
def digitTick (v n : Nat) : ℤ := (digit v n:ℤ)-2^575
def total (v n : Nat) : ℤ := (accumulate (digit v) n : ℤ)-(n:ℤ)*2^575
def coefficientQ (t : Array Nat) (p s k b n : Nat) : ℚ :=
  (digitTick (coeffCode t p s k b) n:ℚ)/(2:ℚ)^512
theorem total_eq (v n : Nat) : total v n = ∑ i : Fin n, digitTick v i.val := by
  simp [total,digitTick,accumulate_eq,Finset.sum_sub_distrib]

def sumPass (t c : Array Nat) (p s k : Nat) : Bool := decide (
    endpointTick t s 3 k 0 ≤ total (coeffCode c p s k 0) p + endpointTick t s 2 k 0 ∧
    total (coeffCode c p s k 1) p + endpointTick t s 2 k 1 ≤ endpointTick t s 3 k 1)

theorem sum_pass_sound {t c : Array Nat} {p s k : Nat} (h : sumPass t c p s k=true) :
    endpointQ t s 3 k 0 ≤ (∑ n : Fin p,coefficientQ c p s k 0 n.val)+endpointQ t s 2 k 0 ∧
    (∑ n : Fin p,coefficientQ c p s k 1 n.val)+endpointQ t s 2 k 1 ≤ endpointQ t s 3 k 1 := by
  have both := of_decide_eq_true h
  change _ ≤ total _ _ + _ ∧ total _ _ + _ ≤ _ at both
  rw [total_eq,total_eq] at both
  have cast₁ := (Int.cast_le (R:=ℚ)).mpr both.1
  have cast₂ := (Int.cast_le (R:=ℚ)).mpr both.2
  push_cast at cast₁ cast₂
  simp only [endpointQ,coefficientQ,←Finset.sum_div,←add_div]
  exact ⟨div_le_div_of_nonneg_right cast₁ (by positivity),
         div_le_div_of_nonneg_right cast₂ (by positivity)⟩

/-- The real sums may use different Taylor intermediate times in each
    component. Only the componentwise tail membership is required. -/
theorem exit_of_coefficients {t c : Array Nat} {p s k : Nat} (h : sumPass t c p s k=true)
    (a : Fin p → ℝ) (r : ℝ)
    (ha : ∀ n, a n ∈ Set.Icc (coefficientQ c p s k 0 n.val:ℝ) (coefficientQ c p s k 1 n.val:ℝ))
    (hr : r ∈ Set.Icc (endpointQ t s 2 k 0:ℝ) (endpointQ t s 2 k 1:ℝ)) :
    (∑ n, a n)+r ∈ Set.Icc (endpointQ t s 3 k 0:ℝ) (endpointQ t s 3 k 1:ℝ) := by
  have lo := (Rat.cast_le (K:=ℝ)).mpr (sum_pass_sound h).1
  have hi := (Rat.cast_le (K:=ℝ)).mpr (sum_pass_sound h).2
  push_cast at lo hi
  exact ⟨lo.trans (add_le_add (Finset.sum_le_sum fun n _ => (ha n).1) hr.1),
    (add_le_add (Finset.sum_le_sum fun n _ => (ha n).2) hr.2).trans hi⟩
#print axioms exit_of_coefficients
end HopfSpec.Round2hTrace
