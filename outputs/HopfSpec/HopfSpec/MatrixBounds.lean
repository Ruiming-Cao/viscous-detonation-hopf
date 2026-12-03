import HopfSpec.IntervalBounds
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Rat.BigOperators
import Mathlib.Data.Complex.BigOperators

open scoped BigOperators
namespace HopfSpec

def sumBox {n : ℕ} (B : Fin n → QInterval) : QInterval :=
  ⟨(∑ j, (B j).fst, ∑ j, (B j).snd), Finset.sum_le_sum (fun j _ => (B j).fst_le_snd)⟩

theorem sumBox_sound {n : ℕ} (B : Fin n → QInterval) (v : Fin n → ℝ)
    (h : ∀ j, encloses (B j) (v j)) : encloses (sumBox B) (∑ j, v j) := by
  unfold encloses sumBox
  push_cast
  exact ⟨Finset.sum_le_sum (fun j _ => (h j).1), Finset.sum_le_sum (fun j _ => (h j).2)⟩

def productBox {m n p : ℕ} (A : Matrix (Fin m) (Fin n) QInterval)
    (B : Matrix (Fin n) (Fin p) QInterval) : Matrix (Fin m) (Fin p) QInterval :=
  fun i j => sumBox (fun k => boxMul (A i k) (B k j))

def productCheck {m n p : ℕ} (A : Matrix (Fin m) (Fin n) QInterval)
    (B : Matrix (Fin n) (Fin p) QInterval) (Y : Matrix (Fin m) (Fin p) QInterval) : Bool :=
  decide (∀ i j, containedCheck (productBox A B i j) (Y i j) = true)

theorem productCheck_sound {m n p : ℕ} {A : Matrix (Fin m) (Fin n) QInterval}
    {B : Matrix (Fin n) (Fin p) QInterval} {Y : Matrix (Fin m) (Fin p) QInterval}
    {U : Matrix (Fin m) (Fin n) ℝ} {V : Matrix (Fin n) (Fin p) ℝ}
    (hy : productCheck A B Y = true) (hu : ∀ i k, encloses (A i k) (U i k))
    (hv : ∀ k j, encloses (B k j) (V k j)) (i j) : encloses (Y i j) ((U*V) i j) := by
  apply containedCheck_sound ((of_decide_eq_true hy) i j)
  exact sumBox_sound _ _ (fun k => boxMul_sound (hu i k) (hv k j))

abbrev QRectangle := QInterval × QInterval
def enclosesComplex (B : QRectangle) (z : ℂ) : Prop := encloses B.1 z.re ∧ encloses B.2 z.im

private def rectangleMul (A B : QRectangle) : QRectangle :=
  (boxAdd (boxMul A.1 B.1) (boxNeg (boxMul A.2 B.2)),
   boxAdd (boxMul A.1 B.2) (boxMul A.2 B.1))

private theorem rectangleMul_sound {A B : QRectangle} {u v : ℂ}
    (hu : enclosesComplex A u) (hv : enclosesComplex B v) :
    enclosesComplex (rectangleMul A B) (u*v) := by
  exact ⟨by simpa only [Complex.mul_re,sub_eq_add_neg] using
    boxAdd_sound (boxMul_sound hu.1 hv.1) (boxNeg_sound (boxMul_sound hu.2 hv.2)),
    boxAdd_sound (boxMul_sound hu.1 hv.2) (boxMul_sound hu.2 hv.1)⟩

def complexProductCheck {m n p : ℕ} (A : Matrix (Fin m) (Fin n) QRectangle)
    (B : Matrix (Fin n) (Fin p) QRectangle) (Y : Matrix (Fin m) (Fin p) QRectangle) : Bool :=
  decide (∀ i j, containedCheck (sumBox (fun k => (rectangleMul (A i k) (B k j)).1)) (Y i j).1 = true ∧
    containedCheck (sumBox (fun k => (rectangleMul (A i k) (B k j)).2)) (Y i j).2 = true)

theorem complexProductCheck_sound {m n p : ℕ} {A : Matrix (Fin m) (Fin n) QRectangle}
    {B : Matrix (Fin n) (Fin p) QRectangle} {Y : Matrix (Fin m) (Fin p) QRectangle}
    {U : Matrix (Fin m) (Fin n) ℂ} {V : Matrix (Fin n) (Fin p) ℂ}
    (hy : complexProductCheck A B Y = true) (hu : ∀ i k, enclosesComplex (A i k) (U i k))
    (hv : ∀ k j, enclosesComplex (B k j) (V k j)) (i j) : enclosesComplex (Y i j) ((U*V) i j) := by
  obtain ⟨hl,hr⟩ := (of_decide_eq_true hy) i j
  have h k := rectangleMul_sound (hu i k) (hv k j)
  simp only [enclosesComplex, Matrix.mul_apply, Complex.re_sum, Complex.im_sum]
  exact ⟨containedCheck_sound hl (sumBox_sound _ _ (fun k => (h k).1)),
    containedCheck_sound hr (sumBox_sound _ _ (fun k => (h k).2))⟩

/-- Largest possible displacement from a proposed rational matrix entry. -/
def entryRadius (I : QInterval) (c : ℚ) := max (c-I.fst) (I.snd-c)

private theorem entryRadius_bound {I : QInterval} {u : ℝ} (c : ℚ) (h : encloses I u) :
    |u-(c:ℝ)| ≤ (entryRadius I c : ℝ) := by
  unfold entryRadius
  push_cast
  apply abs_le.mpr
  exact ⟨by linarith [h.1, le_max_left ((c:ℝ)-I.fst) ((I.snd:ℝ)-c)],
    (sub_le_sub_right h.2 _).trans (le_max_right _ _)⟩

def rowErrorCheck {m n : ℕ} (A : Matrix (Fin m) (Fin n) QInterval)
    (C : Matrix (Fin m) (Fin n) ℚ) (ε : ℚ) : Bool :=
  decide (0 ≤ ε ∧ ∀ i, ∑ j, entryRadius (A i j) (C i j) ≤ ε)

/-- An accepted row-sum certificate controls the action of the true error
matrix on every real vector with the given componentwise bound. -/
theorem rowErrorCheck_sound {m n : ℕ} {A : Matrix (Fin m) (Fin n) QInterval}
    {C : Matrix (Fin m) (Fin n) ℚ} {U : Matrix (Fin m) (Fin n) ℝ} {ε : ℚ}
    (h : rowErrorCheck A C ε = true) (hu : ∀ i j, encloses (A i j) (U i j))
    (v : Fin n → ℝ) {s : ℝ} (hs : 0 ≤ s) (hv : ∀ j, |v j| ≤ s) (i : Fin m) :
    |U.mulVec v i - Matrix.mulVec (fun k j => (C k j : ℝ)) v i| ≤
      (ε:ℝ)*s := by
  have hr := (of_decide_eq_true h).2 i
  have hr' : ∑ j, (entryRadius (A i j) (C i j) : ℝ) ≤ (ε:ℝ) := by exact_mod_cast hr
  simp only [Matrix.mulVec, dotProduct, ← Finset.sum_sub_distrib, ← sub_mul]
  calc
    _ ≤ ∑ j, |(U i j - (C i j:ℝ))*v j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, (entryRadius (A i j) (C i j) : ℝ)*s := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      have hj := entryRadius_bound (C i j) (hu i j)
      exact mul_le_mul hj (hv j) (abs_nonneg _) ((abs_nonneg _).trans hj)
    _ ≤ (ε:ℝ)*s := by rw [← Finset.sum_mul]; exact mul_le_mul_of_nonneg_right hr' hs

end HopfSpec
