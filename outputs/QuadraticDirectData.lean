import QuadraticDirectCore

open scoped BigOperators
open private HopfSpec.QuadraticDirect.flat_sum from QuadraticDirectCore

namespace HopfSpec.QuadraticDirect
open FrozenMatching

def capBlocks : Array ℕ := packed_f64_rows "../work/round2g-direct-caps.bin" 32 256
def capAt (n : Nat) : Nat := (capBlocks[n/64]! >>> (256*(n%64))) % 2^256
def caps : Array ℕ := Array.ofFn (fun n : Fin 2048 => capAt n.val)

set_option maxRecDepth 32768
attribute [local irreducible] capAt
private theorem ofFn_at {N : Nat} (f : Fin N → Nat) (n : Nat) (h : n < N) :
    f ⟨n,h⟩ = (Array.ofFn f)[n]! := by
  have hn : n < (Array.ofFn f).size := by simpa only [Array.size_ofFn] using h
  rw [getElem!_pos (Array.ofFn f) n hn,Array.getElem_ofFn]

theorem capAt_eq (n : Nat) (h : n < 2048) : capAt n = caps[n]! :=
  ofFn_at (fun i : Fin 2048 => capAt i.val) n h

def limits : Array ℕ := packed_f64_rows "../work/round2g-direct-limits.bin" 2 1
/-- Remove the unused prefix once and accumulate each scalar cost directly. -/
def piece (row off n : Nat) := absTicks ((row >>> (64*n)) % 2^64) * capAt (off+n)
def scalarCost (row off : Nat) : Nat :=
  accumulate (fun i => piece row off (4*i) + piece row off (4*i+1) +
    piece row off (4*i+2) + piece row off (4*i+3)) 256

def rowOK (q : ℕ) : Bool :=
  let row := packedA[q]! >>> (64*1666)
  let w := absTicks packedWeights[q/4]!*2^210
  decide (10000*scalarCost row 0 ≤ limits[0]!*w ∧
          10000*scalarCost row 1024 ≤ limits[1]!*w)

set_option maxRecDepth 32768
attribute [local irreducible] packedA caps packedWeights limits
theorem rowOK_bound (q : LeftArc.WeightedBatch.Row) (h : rowOK q.val = true) (b : Fin 2) :
    10000*ticks (flatCap caps b) q ≤ limits[b.val]!*weightTicks q*2^210 := by
  have cost (off : Nat) (hoff : off ≤ 1024) : scalarCost (packedA[q.val]! >>> (64*1666)) off =
      ∑ i : Fin 256, ∑ k : Fin 4, absTicks (wordAt q (source i k)) * caps[off+(4*i.val+k.val)]! := by
    rw [scalarCost,accumulate_eq]
    apply Finset.sum_congr rfl
    intro i _
    have pt (k : Fin 4) : piece (packedA[q.val]! >>> (64*1666)) off (4*i.val+k.val) =
        absTicks (wordAt q (source i k)) * caps[off+(4*i.val+k.val)]! := by
      dsimp only [piece,wordAt,source]
      rw [← Nat.shiftRight_add, capAt_eq _ (by have := i.isLt; have := k.isLt; omega)]
      congr 4
      omega
    simp only [←pt, Fin.sum_univ_four]
    rfl
  unfold rowOK at h
  have h' := of_decide_eq_true h
  change 10000*scalarCost _ 0 ≤ _ ∧ 10000*scalarCost _ 1024 ≤ _ at h'
  rw [cost 0 (by decide),cost 1024 (by decide)] at h'
  fin_cases b
  · simpa only [ticks,flatCap,Fin.val_zero,Nat.zero_mul,Nat.mul_assoc,weightTicks] using h'.1
  · simpa only [ticks,flatCap,Fin.val_one,Nat.one_mul,Nat.mul_assoc,weightTicks] using h'.2

end HopfSpec.QuadraticDirect
