import Mathlib.Data.Matrix.Notation
import Mathlib.Data.Int.Basic

namespace HopfSpec.CoarseEulerData
abbrev Pair := ℤ × ℤ
abbrev ZBox := Fin 4 → Pair
def S : ℤ := 2^42
def point (a : ℤ) : Pair := (a,a)
def ceilDiv (a b : ℤ) := -((-a)/b)
def plus (x y : Pair) : Pair := (x.1+y.1,x.2+y.2)
def minus (x y : Pair) : Pair := (x.1-y.2,x.2-y.1)
def lowP (x y : Pair) := min (min (x.1*y.1) (x.1*y.2)) (min (x.2*y.1) (x.2*y.2))
def highP (x y : Pair) := max (max (x.1*y.1) (x.1*y.2)) (max (x.2*y.1) (x.2*y.2))
def times (x y : Pair) : Pair := (lowP x y/S,ceilDiv (highP x y) S)
def inverse (x : Pair) : Pair := (S^2/x.2,ceilDiv (S^2) x.1)
def doublePow (x : Pair) : ℕ → Pair
  | 0 => x
  | n+1 => let t := doublePow x n; times t t

def V : Pair := (1125993626949,1125993626950)
def K : Pair := (39815341381071,39815341381072)
def Q : Pair := (2726788836884,2726788836885)
def G : Pair := (3966695435149,3966695435151)
def A : Pair := (44017178334640,44017178334700)
def C : Pair := (-17034902893980,-17034902893940)
def D : Pair := (-2763855730210,-2763855730207)
def powArg (g : Pair) := times (point (5*S/128)) (inverse g)
def burnI (g : Pair) : Pair :=
  let a := powArg g
  ((doublePow (point (max 0 (S-a.2))) 6).1,
   (doublePow (inverse (point (S+a.1))) 6).2)

def fieldBox (b : ZBox) : ZBox :=
  let u := b 0; let e := b 1; let z := b 2; let j := b 3
  let v := plus V u
  let uu := times u u
  let ej := plus e (times Q (plus z j))
  let m := fun k : ℤ => times (point (k*S))
  let dz := m 20 (times (times v v) j)
  ![minus (minus (times A u) (m 4 e)) (m 20 uu),
    plus (minus (times C u) (m 20 (times V ej)))
      (m 20 (times u (plus (minus (times D u) ej) (times (point (S/2)) uu)))),
    dz,minus (times K (times (burnI (plus G e)) z)) dz]

def inside (x b : Pair) : Prop := b.1 ≤ x.1 ∧ x.2 ≤ b.2
instance (x b : Pair) : Decidable (inside x b) := by unfold inside; infer_instance

def stepPass (n : ℕ) (x b y : ZBox) : Bool :=
  let h := S/(4*(n:ℤ))
  let f := fieldBox b
  decide (0<n ∧ h*(4*(n:ℤ))=S ∧ 0<(plus V (b 0)).1 ∧ 0<(plus G (b 1)).1 ∧
    0≤(powArg (plus G (b 1))).1 ∧
    ∀ j, inside (plus (x j) (times (0,h) (f j))) (b j) ∧
      inside (plus (x j) (times (point h) (f j))) (y j) ∧ inside (x j) (b j))
end HopfSpec.CoarseEulerData
