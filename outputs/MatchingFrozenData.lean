import LeftArcCalibrated
import Lean

open Lean Elab Term

namespace HopfSpec.FrozenMatching

/-- Pack little-endian bytes in a balanced tree, so that the cost of
    constructing a row literal does not grow quadratically with its length. -/
private partial def pack (data : ByteArray) (start size : Nat) : Nat := Id.run do
  if size ≤ 8 then
    let mut acc : Nat := 0
    for j in [:size] do
      acc := acc + (data[start+j]!.toNat <<< (8*j))
    return acc
  let half := size/2
  return pack data start half + (pack data (start+half) (size-half) <<< (8*half))

/-- The file reader constructs only natural-number literals. The kernel
    receives the complete matrix data, without an external proof oracle. -/
elab "packed_f64_rows " path:str n:num m:num : term => do
  let ctx ← readThe Lean.Core.Context
  let some root := (System.FilePath.mk ctx.fileName).parent
    | throwError "source directory unavailable"
  let data ← IO.FS.readBinFile (root / path.getString)
  let rows := n.getNat
  let width := 8*m.getNat
  unless data.size == rows*width do throwError "unexpected binary matrix dimensions"
  let literals := (List.range rows).map fun i => mkRawNatLit (pack data (i*width) width)
  Meta.mkArrayLit (mkConst ``Nat) literals

set_option maxRecDepth 30000
set_option maxHeartbeats 4000000
def packedA : Array Nat := packed_f64_rows "../work/round2d-A.f64le" 2708 2708
def packedWeights : Array Nat := packed_f64_rows "../work/round2d-radii.f64le" 677 1

/-- Exact rational value of a finite binary64 bit pattern, including subnormals. -/
def absTicks (word : Nat) : Nat :=
  let exponent : Nat := (word >>> 52) % 2048
  let fraction : Nat := word % 2^52
  if exponent = 0 then fraction else (fraction+2^52) <<< (exponent-1)

def rationalWord (word : Nat) : ℚ :=
  let magnitude : ℚ := (absTicks word : ℚ)/2^1074
  if word < 2^63 then magnitude else -magnitude

def wordAt (q j : Fin 2708) : Nat := (packedA[q.val]! >>> (64*j.val)) % 2^64
def entry (q j : Fin 2708) : ℚ := rationalWord (wordAt q j)

def nodeWeight (i : Fin 677) : ℚ := rationalWord packedWeights[i.val]!

theorem nodeWeight_pos : ∀ i : Fin 677, 0 < nodeWeight i := by decide +kernel
theorem weightWord_unsigned : ∀ i : Fin 677, packedWeights[i.val]! < 2^63 := by decide +kernel

def rowWeight (q : Fin 2708) : ℚ := nodeWeight ⟨q.val/4, by omega⟩
theorem rowWeight_pos (q : Fin 2708) : 0 < rowWeight q := nodeWeight_pos _

#print axioms rowWeight_pos
end HopfSpec.FrozenMatching
