import Lean
open Lean Elab Term
namespace HopfSpec.LiteRows

private partial def pack (data : ByteArray) (start size : Nat) : Nat := Id.run do
  if size ≤ 8 then
    let mut acc : Nat := 0
    for j in [:size] do
      acc := acc + (data[start+j]!.toNat <<< (8*j))
    return acc
  let half := size/2
  return pack data start half + (pack data (start+half) (size-half) <<< (8*half))

elab "lite_pack " path:str n:num m:num : term => do
  let ctx ← readThe Lean.Core.Context
  let some root := (System.FilePath.mk ctx.fileName).parent | throwError "missing source directory"
  let data ← IO.FS.readBinFile (root / path.getString)
  let rows := n.getNat
  let width := 8*m.getNat
  unless data.size == rows*width do throwError "unexpected binary dimensions"
  Meta.mkArrayLit (mkConst ``Nat) ((List.range rows).map fun i => mkRawNatLit (pack data (i*width) width))

def weights : Array Nat := lite_pack "../round2d-radii.f64le" 677 1
def headBlocks : Array Nat := lite_pack "../round2e-trial-blocks.f64le" 352 16
def tailBlocks : Array Nat := lite_pack "../round2f-blocks.f64le" 324 16

def magnitude (word : Nat) : Nat :=
  let exponent := (word >>> 52) % 2048
  let fraction := word % 2^52
  if exponent=0 then fraction else (fraction+2^52) <<< (exponent-1)
def ticks (w : Nat) : Int := if w<2^63 then (magnitude w:Int) else -(magnitude w:Int)
def unit : Int := 2^1074
def atWord (p i : Nat) := ticks ((p >>> (64*i)) % 2^64)
def weight (n : Nat) := ticks weights[n]!
def blockWord (n : Nat) := if n<352 then headBlocks[n]! else tailBlocks[n-352]!

def left (i : Fin 2) (c : Fin 4) : Int :=
  let factors : Array Int := #[6926553530299049,899261891084245,424470386609523,3852902181894855,
    0,0,-2790087226657107,8564172562615231]
  let exps : Array Nat := #[55,50,50,53,0,0,53,53]
  let k:=4*i.val+c.val
  factors[k]! * (2:Int)^(1074-exps[k]!)

def colTick (p n : Nat) (c : Fin 4) : Int :=
  (if n < 676 then
    let b := blockWord n
    atWord p (2+4*n)*atWord b c.val+
      atWord p (2+4*n+1)*atWord b (4+c.val)+
      atWord p (2+4*n+2)*atWord b (8+c.val)+
      atWord p (2+4*n+3)*atWord b (12+c.val) else 0) -
    (if 0<n then atWord p (2+4*(n-1)+c.val)*unit else 0) +
    ((if n=672 ∧ c=0 then atWord p 2706*unit else 0)+
     (if n=676 ∧ (c=2 ∨ c=3) then atWord p 2707*unit else 0))+
    (if n=0 then atWord p 0*left 0 c+atWord p 1*left 1 c else 0)

def ab (p q j : Nat) : Int := ((if q=j then weight (q/4)*unit^2 else 0)-
    colTick p (j/4) ⟨j%4,Nat.mod_lt _ (by decide)⟩ * weight (j/4)).natAbs
def sumFrom (f : Nat → Int) (s : Nat) : Nat → Int
  | 0 => 0
  | n+1 => sumFrom f s n + f (s+n)

def budget (p q : Nat) : Prop := sumFrom (ab p q) 0 2708 * 25 ≤ weight (q/4)*unit^2
instance (p q : Nat) : Decidable (budget p q) := inferInstanceAs (Decidable (_≤_))

end HopfSpec.LiteRows
