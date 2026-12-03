import Lean

namespace Lane
abbrev Z := Int
structure Four where
  a : Z
  b : Z
  c : Z
  d : Z
  deriving Inhabited
def base : Z := 2^704
def half : Nat := 2^703
def bias : Z := (half:Z)*(1+base+(base*base)+(base*base*base))
def pack (r : Four) : Z := r.a+base*(r.b+base*(r.c+base*r.d))
def dot (a b : Four) : Z := a.a*b.a+a.b*b.b+a.c*b.c+a.d*b.d
def digitAbs (v : Nat) : Nat :=
  let d := v % (2^704)
  if d < half then half-d else d-half
def norm4 (s : Z) : Nat :=
  let v := (s+bias).toNat
  let b := v >>> 704
  let c := b >>> 704
  let d := c >>> 704
  digitAbs v + digitAbs b + digitAbs c + digitAbs d
structure Block where
  matrix : Four
  weight : Nat
  deriving Inhabited
structure Inlet where
  first : Z
  phase : Z
  terminal : Z
  diag : Z
  diagNode : Nat
  deriving Inhabited
def eval (r : Inlet) (n : Nat) (p : Z) (a : Four) (b : Block) : Nat :=
  let ordinary := p*(2^149)-dot a b.matrix
  let delta := if n==r.diagNode then r.diag else 0
  let extra := if n==0 then r.first else if n==672 then r.phase else if n==676 then r.terminal else 0
  norm4 (ordinary+delta-extra) * b.weight
def slice (r : Inlet) (n : Nat) (previous : Z) : List Four → List Block → Nat
  | a::as, b::bs => eval r n previous a b + slice r (n+1) (pack a) as bs
  | _, _ => 0
end Lane
