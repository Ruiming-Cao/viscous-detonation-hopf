import QuadraticDirectData

open Lean Elab Term
namespace HopfSpec.QuadraticReport

/-- An endpoint is an integer multiple of 10⁻¹⁰⁰. Its magnitude and sign
    are packed in an unsigned word. All discarded divisions are forbidden. -/
private def decimalWord (s : String) : Option Nat := do
  let [m,e] := s.splitOn "e" | none
  let e ← (if e.startsWith "+" then e.drop 1 else e).toInt?
  let neg := m.startsWith "-"
  let m := if neg then m.drop 1 else m
  let [d,f] := m.splitOn "." | none
  guard (d.length == 1 && f.length == 48)
  let n ← (d++f).toNat?
  let exp : Int := 100 + e - (f.length : Int)
  guard (0 ≤ exp)
  let w := 2 * n * 10^exp.toNat + (if neg then 1 else 0)
  guard (w < 2^512)
  pure w

elab "decimal_report " path:str nc:num : term => do
  let ctx ← readThe Lean.Core.Context
  let some root := (System.FilePath.mk ctx.fileName).parent | throwError "missing source directory"
  let rows := (← IO.FS.readFile (root / path.getString)).trim.splitOn "\n"
  unless rows.length == 256 do throwError "wrong row count"
  let cols := nc.getNat
  let mut literals := #[]
  for (row,i) in rows.zipIdx do
    let words := (row.trim.splitOn " ").toArray
    unless words.size == 2*cols+5 && words[0]!.toNat? == some (416+i) do
      throwError "invalid row {i}"
    let mut r := 0
    for j in [:2*cols] do
      let some w := decimalWord words[1+j]! | throwError "invalid endpoint {i}/{j}"
      r := r + (w <<< (512*j))
    literals := literals.push (mkRawNatLit r)
  Meta.mkArrayLit (mkConst ``Nat) literals.toList

def centers : Array Nat := decimal_report "../work/round2g-validated-center-416-672-32x22.txt" 4
def variations : Array Nat := decimal_report "../work/round2g-validated-variation-416-672-32x18.txt" 16

def endpoint (rows : Array Nat) (i : Fin 256) (col : Nat) (upper : Bool) : ℚ :=
  let j := 2*col + (if upper then 1 else 0)
  let w := (rows[i.val]! >>> (512*j)) % 2^512
  let m : ℚ := (w/2 : Nat) / (10:ℚ)^100
  if w%2=0 then m else -m

def cLo (i : Fin 256) (k : Fin 4) := endpoint centers i k.val false
def cHi (i : Fin 256) (k : Fin 4) := endpoint centers i k.val true
def vLo (i : Fin 256) (k j : Fin 4) := endpoint variations i (4*k.val+j.val) false
def vHi (i : Fin 256) (k j : Fin 4) := endpoint variations i (4*k.val+j.val) true
def node (i : Fin 256) : Fin 677 := ⟨416+i.val, by omega⟩

end HopfSpec.QuadraticReport
