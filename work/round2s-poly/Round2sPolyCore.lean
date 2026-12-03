import Round2qPhysical

/-! Integer Horner polynomials. The identities follow the list recurrences
used for rational coefficients in RatePolynomialOps. All concrete checks
run over integers, with the common denominator kept outside the convolution. -/
namespace HopfSpec.ColdPoly

structure Curve where
  a : List ℤ
  b : List ℤ
  j : List ℤ
  n : ℤ

def D : ℤ := 10^70
def denom : ℤ := 50000*D^3
noncomputable def val : List ℤ → ℝ → ℝ
  | [], _ => 0
  | a::p, t => (a:ℝ)+t*val p t
def plus : List ℤ → List ℤ → List ℤ
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::plus p q
def scale (a : ℤ) (p : List ℤ) := p.map (a*·)
def prod : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | a::p, q => plus (scale a q) (0::prod p q)
def diff : List ℤ → List ℤ
  | [] => []
  | _::p => plus p (0::diff p)
def l1 : List ℤ → ℤ
  | [] => 0
  | a::p => |a|+l1 p

theorem val_add (p q : List ℤ) (t : ℝ) : val (plus p q) t=val p t+val q t := by
  induction p generalizing q with
  | nil => simp [plus,val]
  | cons a p ih =>
    cases q with
    | nil => simp [plus,val]
    | cons b q => simp [plus,val,ih]; ring

theorem val_scale (a : ℤ) (p : List ℤ) (t : ℝ) : val (scale a p) t=(a:ℝ)*val p t := by
  induction p with
  | nil => simp [scale,val]
  | cons b p ih => simp [scale,val] at *; rw [ih]; ring

theorem val_mul (p q : List ℤ) (t : ℝ) : val (prod p q) t=val p t*val q t := by
  induction p with
  | nil => simp [prod,val]
  | cons a p ih => simp [prod,val_add,val_scale,val,ih]; ring

theorem val_diff_deriv (p : List ℤ) (t : ℝ) : HasDerivAt (val p) (val (diff p) t) t := by
  induction p with
  | nil => simpa [diff,val] using (hasDerivAt_const t (0:ℝ))
  | cons a p ih =>
    convert (((hasDerivAt_id t).mul ih).const_add (a:ℝ)) using 1
    simp [diff,val_add,val]

theorem val_l1 (p : List ℤ) {t : ℝ} (ht : |t|≤1) : |val p t|≤(l1 p:ℝ) := by
  induction p with
  | nil => simp [val,l1]
  | cons a p ih =>
    simp only [val,l1,Int.cast_add,Int.cast_abs]
    exact (abs_add_le _ _).trans (add_le_add_left
      ((abs_mul t (val p t)).le.trans ((mul_le_mul_of_nonneg_right ht (abs_nonneg _)).trans
        (by simpa only [one_mul] using ih))) _)

def errA (c : Curve) : List ℤ :=
  plus (scale (8*50000*D^2) (diff c.a))
    (plus (scale (20*49377*D^2) c.a) (plus (scale (20*50000*D) (prod c.a c.a))
      (scale (20*10000*D^2) c.b)))
def errB (c : Curve) : List ℤ :=
  let force := plus (scale 25000 (prod c.a c.a))
    (plus (scale (-50000*D) c.b) (plus (scale (-623*D) c.a) [-31000*D*c.n]))
  plus (scale (8*50000*D^2) (diff c.b)) (scale (-20) (prod (plus [D] c.a) force))
def errJ (c : Curve) : List ℤ :=
  let v := plus [D] c.a
  plus (scale (8*50000*D^2) (diff c.j)) (scale (20*50000) (prod (prod v v) c.j))

def localCheck (c : Curve) : Prop :=
  l1 (errA c)*10^46≤denom ∧ l1 (errB c)*10^46≤denom ∧ l1 (errJ c)*10^46≤denom ∧
  10*l1 c.a≤D ∧ 10000*l1 c.b≤77*D ∧ 10*l1 c.j≤D ∧ 10*|c.n|≤D
instance (c : Curve) : Decidable (localCheck c) := inferInstanceAs (Decidable (_ ∧ _))

def ival : List ℤ → ℤ → ℤ
  | [], _ => 0
  | a::p, t => a+t*ival p t

theorem val_int (p : List ℤ) (t : ℤ) : val p (t:ℝ)=(ival p t:ℝ) := by
  induction p with
  | nil => simp [val,ival]
  | cons a p ih => simp [val,ival,ih]

def endpointQ (c : Curve) (r : ℤ) : Fin 4 → ℚ :=
  let d := (D:ℚ)
  ![1+(ival c.a r:ℚ)/d,623/10000+(ival c.b r:ℚ)/d,
    1+(c.n:ℚ)/d-(ival c.j r:ℚ)/d,(ival c.j r:ℚ)/d]
end HopfSpec.ColdPoly
