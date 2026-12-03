import HopfSpec.FirstBlockField

namespace HopfSpec.RatePrimitiveData

noncomputable def eval : List ℚ → ℝ → ℝ
  | [],_ => 0
  | a::p,t => (a:ℝ)+t*eval p t

def plus : List ℚ → List ℚ → List ℚ
  | [],q => q
  | p,[] => p
  | a::p,b::q => (a+b)::plus p q

def prod : List ℚ → List ℚ → List ℚ
  | [],_ => []
  | a::p,q => plus (q.map (a*·)) (0::prod p q)

def diff : List ℚ → List ℚ
  | [] => []
  | _::p => plus p (0::diff p)

def l1 : List ℚ → ℚ
  | [] => 0
  | a::p => |a|+l1 p

theorem eval_plus (p q : List ℚ) (t : ℝ) :
    eval (plus p q) t=eval p t+eval q t := by
  induction p generalizing q with
  | nil => simp [plus,eval]
  | cons a p ih =>
    cases q with
    | nil => simp [plus,eval]
    | cons b q => simp [plus,eval,ih]; ring

theorem eval_scale (a : ℚ) (q : List ℚ) (t : ℝ) :
    eval (q.map (a*·)) t=(a:ℝ)*eval q t := by
  induction q with
  | nil => simp [eval]
  | cons b q ih => simp [eval,ih]; ring

theorem eval_prod (p q : List ℚ) (t : ℝ) :
    eval (prod p q) t=eval p t*eval q t := by
  induction p with
  | nil => simp [prod,eval]
  | cons a p ih => simp [prod,eval_plus,eval_scale,eval,ih]; ring

theorem hasDeriv_eval (p : List ℚ) (t : ℝ) :
    HasDerivAt (eval p) (eval (diff p) t) t := by
  induction p with
  | nil => simpa [diff,eval] using (hasDerivAt_const t (0:ℝ))
  | cons a p ih =>
    convert (((hasDerivAt_id t).mul ih).const_add (a:ℝ)) using 1
    simp [diff,eval_plus,eval]

theorem eval_bound (p : List ℚ) {t : ℝ} (ht : |t|≤1) :
    |eval p t|≤(l1 p:ℝ) := by
  induction p with
  | nil => simp [eval,l1]
  | cons a p ih =>
    simp only [eval,l1,Rat.cast_add,Rat.cast_abs]
    exact (abs_add_le _ _).trans (add_le_add_left
      ((abs_mul t (eval p t)).le.trans ((mul_le_mul_of_nonneg_right ht (abs_nonneg _)).trans
        (by simpa only [one_mul] using ih))) _)

end HopfSpec.RatePrimitiveData
