import Round2hTaylorArc

namespace HopfSpec.Round2hTaylor
/-- Two unnormalized rational endpoints sharing one positive denominator.
 Keeping that denominator across convolution terms avoids repeated rational normalization. -/
structure FractionBox where
  l : ℤ
  u : ℤ
  d : ℕ
  pos : 0<d
  ord : l≤u

namespace FractionBox
def view (x : FractionBox) : QInterval :=
  ⟨((x.l:ℚ)/x.d,(x.u:ℚ)/x.d),div_le_div_of_nonneg_right (by exact_mod_cast x.ord) (by positivity)⟩

def fraction (a : ℤ) (d : ℕ) (h : 0<d) : FractionBox := ⟨a,a,d,h,le_rfl⟩
theorem fraction_view (a : ℤ) (d : ℕ) (h : 0<d) :
    (fraction a d h).view=point ((a:ℚ)/d) := rfl

def neg (x : FractionBox) : FractionBox := ⟨-x.u,-x.l,x.d,x.pos,neg_le_neg x.ord⟩
theorem neg_view (x : FractionBox) : x.neg.view=boxNeg x.view := by
  apply NonemptyInterval.ext
  simp [neg,view,boxNeg,neg_div]

def den (x y : FractionBox) := x.d.lcm y.d
private theorem den_pos (x y : FractionBox) : 0<den x y := Nat.lcm_pos x.pos y.pos

def add (x y : FractionBox) : FractionBox :=
  let d := den x y
  let a : ℤ := (d/x.d : ℕ)
  let b : ℤ := (d/y.d : ℕ)
  ⟨x.l*a+y.l*b,x.u*a+y.u*b,d,den_pos x y,
    add_le_add (mul_le_mul_of_nonneg_right x.ord (by positivity)) (mul_le_mul_of_nonneg_right y.ord (by positivity))⟩

private theorem scaled (v : ℤ) (a d : ℕ) (ha : 0<a) (hd : 0<d) (h : a ∣ d) :
    (v:ℚ)*(↑(d/a:ℕ):ℚ)/d=(v:ℚ)/a := by
  have e : (↑(d/a:ℕ):ℚ)*(a:ℚ)=d := by exact_mod_cast Nat.div_mul_cancel h
  have na : (a:ℚ) ≠ 0 := by exact_mod_cast ha.ne'
  have nd : (d:ℚ) ≠ 0 := by exact_mod_cast hd.ne'
  apply (div_eq_div_iff nd na).mpr
  rw [mul_assoc,e]

theorem add_view (x y : FractionBox) : (add x y).view=boxAdd x.view y.view := by
  apply NonemptyInterval.ext
  simp only [view,add,boxAdd,Int.cast_add,Int.cast_mul,Int.cast_natCast,add_div]
  simp only [fun v=>scaled v _ _ x.pos (den_pos x y) (Nat.dvd_lcm_left _ _),
        fun v=>scaled v _ _ y.pos (den_pos x y) (Nat.dvd_lcm_right _ _)]

private def low (x y : FractionBox) := min (min (x.l*y.l) (x.l*y.u)) (min (x.u*y.l) (x.u*y.u))
private def high (x y : FractionBox) := max (max (x.l*y.l) (x.l*y.u)) (max (x.u*y.l) (x.u*y.u))
def mul (x y : FractionBox) : FractionBox :=
  ⟨low x y,high x y,x.d*y.d,Nat.mul_pos x.pos y.pos,
   (min_le_left _ _).trans ((min_le_left _ _).trans ((le_max_left _ _).trans (le_max_left _ _)))⟩
open private HopfSpec.lowerProd HopfSpec.upperProd from HopfSpec.IntervalBounds
theorem mul_view (x y : FractionBox) : (mul x y).view=boxMul x.view y.view := by
  have hd : 0≤(x.d:ℚ)*y.d := by positivity
  apply NonemptyInterval.ext
  simp only [view,mul,boxMul,HopfSpec.lowerProd,HopfSpec.upperProd,
    low,high,Int.cast_min,Int.cast_max,Int.cast_mul,Nat.cast_mul,min_div_div_right hd,
    max_div_div_right hd,div_mul_div_comm]

def fits (a b : FractionBox) := decide (b.l*(a.d:ℤ) ≤ a.l*(b.d:ℤ) ∧ a.u*(b.d:ℤ) ≤ b.u*(a.d:ℤ))
theorem fits_view (a b : FractionBox) : fits a b=containedCheck a.view b.view := by
  unfold fits containedCheck view
  congr 1
  have pa : (0:ℚ)<a.d := by exact_mod_cast a.pos
  have pb : (0:ℚ)<b.d := by exact_mod_cast b.pos
  simp only [div_le_div_iff₀ pa pb,div_le_div_iff₀ pb pa]
  apply propext
  constructor <;> intro h <;> exact_mod_cast h

end FractionBox
end HopfSpec.Round2hTaylor
