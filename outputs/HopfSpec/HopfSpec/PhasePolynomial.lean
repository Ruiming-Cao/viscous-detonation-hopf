import HopfSpec.IgnitionPassage
import HopfSpec.FirstBlockField

noncomputable section
open Set Metric
namespace HopfSpec.PhaseTube
abbrev Poly := List ℤ

def val : Poly → ℝ → ℝ
  | [], _ => 0
  | a::p, t => a+t*val p t
def plus : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::plus p q
def scale (k : ℤ) (p : Poly) := p.map (k*·)
def times : Poly → Poly → Poly
  | [], _ => []
  | a::p,q => plus (scale a q) (0::times p q)
def diff : Poly → Poly
  | [] => []
  | _::p => plus p (0::diff p)
def mag : Poly → ℤ
  | [] => 0
  | a::p => |a|+mag p

@[simp] theorem val_plus (p q : Poly) (s : ℝ) : val (plus p q) s=val p s+val q s := by
  induction p generalizing q with
  | nil => simp [plus,val]
  | cons a p ih => cases q <;> simp [plus,val,ih]; ring
@[simp] theorem val_scale (k : ℤ) (p : Poly) (s : ℝ) : val (scale k p) s=k*val p s := by
  induction p with
  | nil => simp [scale,val]
  | cons a p ih => simp [scale,val] at ih ⊢; rw [ih]; ring
@[simp] theorem val_times (p q : Poly) (s : ℝ) : val (times p q) s=val p s*val q s := by
  induction p with
  | nil => simp [times,val]
  | cons a p ih => simp [times,val,ih]; ring
theorem val_deriv (p : Poly) (s : ℝ) : HasDerivAt (val p) (val (diff p) s) s := by
  induction p with
  | nil => simpa [diff,val] using hasDerivAt_const s (0:ℝ)
  | cons a p ih =>
    convert (((hasDerivAt_id s).mul ih).const_add (a:ℝ)) using 1
    simp [diff,val]
theorem val_bound (p : Poly) {s : ℝ} (hs : s ∈ Icc 0 1) : |val p s| ≤ (mag p:ℝ) := by
  induction p with
  | nil => simp [val,mag]
  | cons a p ih =>
    rw [val,mag,Int.cast_add,Int.cast_abs]
    refine (abs_add_le ..).trans (add_le_add_left ?_ _)
    rw [abs_mul,abs_of_nonneg hs.1]
    exact (mul_le_mul_of_nonneg_right hs.2 (abs_nonneg _)).trans (by simpa using ih)
theorem val_tail (p : Poly) {s : ℝ} (hs : s ∈ Icc 0 1) :
    |val p s-(p.headD 0:ℝ)| ≤ (mag p.tail:ℝ) := by
  cases p with
  | nil => simp [val,mag]
  | cons a p =>
    simp only [val,List.headD_cons,List.tail_cons,add_sub_cancel_left,abs_mul,abs_of_nonneg hs.1]
    exact (mul_le_mul_of_nonneg_right hs.2 (abs_nonneg _)).trans (by simpa using val_bound p hs)

def den : ℤ := 10^36
def common : ℤ := 2500*den^3
structure Row where
  x : Poly
  y : Poly
  j : Poly
  entry : ℤ
  radius : ℤ
  exponent : ℕ
  invStep : ℕ
deriving Inhabited

def pol (d : Row) : Fin 4 → Poly := ![d.x,d.y,d.j,[]]
def path (d : Row) (s : ℝ) : ProfilePoint := fun i => val (pol d i) s / den
def velocity (d : Row) (s : ℝ) : ProfilePoint := fun i => val (diff (pol d i)) s / den
theorem path_deriv (d : Row) (s : ℝ) : HasDerivAt (path d) (velocity d s) s :=
  hasDerivAt_pi.mpr (fun i => (val_deriv (pol d i) s).div_const _)

def numer (d : Row) : Fin 4 → Poly :=
  let v := plus [den] d.x
  let xx := times d.x d.x
  ![scale den (plus (scale den (plus (scale 49377 d.x) (scale 10000 d.y))) (scale 50000 xx)),
    times v (plus (scale den (plus (scale 50000 d.y) (scale 623 d.x))) (scale (-25000) xx)),
    scale 50000 (times (times v v) d.j),[]]

def residual (d : Row) (i : Fin 4) := plus (numer d i)
  (scale (-(d.invStep:ℤ)*2500*den^2) (diff (pol d i)))
def residMax (d : Row) := max (max (mag (residual d 0)) (mag (residual d 1))) (mag (residual d 2))
def core (u : ProfilePoint) : ProfilePoint :=
  let x := u 0
  let y := u 1
  let j := u 2
  ![(49377/2500)*x+4*y+20*x*x,
    (1+x)*(20*y+(623/2500)*x-10*x*x+(31/25)*u 3),
    20*(1+x)^2*j,0]
theorem residual_identity (d : Row) (s : ℝ) (i : Fin 4) :
    core (path d s) i - (d.invStep:ℝ)*velocity d s i = val (residual d i) s / common := by
  fin_cases i <;> simp [core,path,pol,velocity,residual,numer,val,Matrix.cons_val_two,Matrix.cons_val_three,
    diff,common,den] <;> ring

end HopfSpec.PhaseTube
