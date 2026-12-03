import Mathlib.Data.Nat.Digits
import Mathlib.Data.List.OfFn
import Round2uFrozenCoeff

namespace HopfSpec.PackedBounds
open scoped BigOperators

/-- Entry zero occupies the least significant position. The length is fixed externally. -/
def pack {k : ℕ} (B : ℕ) (v : Fin k → ℕ) : ℕ := Nat.ofDigits B (List.ofFn v)

theorem unpack {k B : ℕ} {x y : Fin k → ℕ} (base : 1 < B)
    (hx : ∀ i, x i < B) (hy : ∀ i, y i < B) (h : pack B x = pack B y) : x = y :=
  List.ofFn_injective <| Nat.ofDigits_inj_of_len_eq base (by simp)
    (List.forall_mem_ofFn_iff.mpr hx) (List.forall_mem_ofFn_iff.mpr hy) h

theorem pack_add {k : ℕ} (B : ℕ) (x y : Fin k → ℕ) :
    pack B x + pack B y = pack B (fun i => x i + y i) := by
  unfold pack
  rw [Nat.ofDigits_add_ofDigits_eq_ofDigits_zipWith_of_length_eq (by simp)]
  congr 1
  apply List.ext_getElem <;> simp

/-- A nonnegative witness for each lane prevents cancellation across columns. -/
theorem le_of_packed_slack {k B : ℕ} {x slack y z : Fin k → ℕ} (base : 1 < B)
    (hx : ∀ i, x i + slack i < B) (hy : ∀ i, y i + z i < B)
    (h : pack B x + pack B slack = pack B y + pack B z) (i : Fin k) :
    x i ≤ y i + z i := by
  rw [pack_add,pack_add] at h
  have e := congrFun (unpack base hx hy h) i
  change x i + slack i = y i + z i at e
  omega

/-- For the signed weighted numerator P-N, two packed identities certify a whole
block of absolute values at once; the cap digits sum to the block budget. -/
theorem abs_sum_le_of_packed {k B : ℕ} {P N cap sp sn : Fin k → ℕ} (base : 1 < B)
    (hp : ∀ i, P i + sp i < B) (hn : ∀ i, N i + sn i < B)
    (hcp : ∀ i, P i + cap i < B) (hcn : ∀ i, N i + cap i < B)
    (pos : pack B P + pack B sp = pack B N + pack B cap)
    (neg : pack B N + pack B sn = pack B P + pack B cap) :
    (∑ i, |(P i : ℤ) - (N i : ℤ)|) ≤ ∑ i, (cap i : ℤ) := by
  apply Finset.sum_le_sum
  intro i _
  have hp' := le_of_packed_slack base hp hcn pos i
  have hn' := le_of_packed_slack base hn hcp neg i
  apply abs_le.mpr
  omega

#print axioms unpack
#print axioms pack_add
#print axioms le_of_packed_slack
#print axioms abs_sum_le_of_packed
end HopfSpec.PackedBounds
