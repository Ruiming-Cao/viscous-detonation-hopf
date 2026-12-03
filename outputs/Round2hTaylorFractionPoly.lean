import Round2hTaylorFraction

namespace HopfSpec.Round2hTaylor.FractionBox

def literal (q : ℚ) := fraction q.num q.den q.den_pos
@[simp] theorem literal_view (q : ℚ) : (literal q).view=point q := by
  rw [literal,fraction_view,Rat.num_div_den]

def lift (I : QInterval) : FractionBox :=
  let lo := literal I.fst
  let hi := literal I.snd
  let l : ℤ := lo.l*(hi.d:ℤ)
  let u : ℤ := hi.u*(lo.d:ℤ)
  ⟨l,u,lo.d*hi.d,Nat.mul_pos lo.pos hi.pos,by
   have eqn := I.fst_le_snd
   have hl := Rat.num_div_den I.fst
   have hu := Rat.num_div_den I.snd
   rw [←hl,←hu] at eqn
   have compare := (div_le_div_iff₀ (by exact_mod_cast I.fst.den_pos : (0:ℚ)<I.fst.den)
      (by exact_mod_cast I.snd.den_pos : (0:ℚ)<I.snd.den)).mp eqn
   exact_mod_cast compare⟩
@[simp] theorem lift_view (I : QInterval) : (lift I).view=I := by
  apply NonemptyInterval.ext
  apply Prod.ext
  · change (((I.fst.num*(I.snd.den:ℤ):ℤ):ℚ)/(I.fst.den*I.snd.den:ℕ)) = I.fst
    push_cast
    rw [mul_div_mul_right _ _ (by exact_mod_cast I.snd.den_pos.ne'),Rat.num_div_den]
  · change (((I.snd.num*(I.fst.den:ℤ):ℤ):ℚ)/(I.fst.den*I.snd.den:ℕ)) = I.snd
    push_cast
    rw [mul_comm (I.fst.den:ℚ),mul_div_mul_right _ _ (by exact_mod_cast I.fst.den_pos.ne'),Rat.num_div_den]

def diff (x y : FractionBox) := add x (neg y)
@[simp] theorem diff_view (x y : FractionBox) : (diff x y).view=Round2hTaylor.sub x.view y.view := by
  rw [diff,add_view,neg_view]; rfl

def sum (f : ℕ→FractionBox) : ℕ → FractionBox
  | 0 => literal 0
  | n+1 => add (sum f n) (f n)
@[simp] theorem sum_view (f : ℕ→FractionBox) (n : ℕ) :
    (sum f n).view=sums (fun k=>(f k).view) n := by
  induction n with
  | zero => exact literal_view 0
  | succ n ih => rw [sum,add_view,ih,sums]

def prod (x y : ℕ→FractionBox) (n : ℕ) := sum (fun j=>mul (x j) (y (n-j))) (n+1)
@[simp] theorem prod_view (x y : ℕ→FractionBox) (n : ℕ) :
    (prod x y n).view=conv (fun j=>(x j).view) (fun j=>(y j).view) n := by
  simp only [prod,sum_view,mul_view,conv]

def rhs (p : Parameters) (x : Fin 4 → ℕ→FractionBox) (b : ℕ→FractionBox) (n : ℕ) : Fin 4 → FractionBox :=
  let V := lift p.vol
  let sq := prod (x 0) (x 0)
  let v2 := fun m => add (add (sq m) (mul (mul (literal 2) V) (x 0 m)))
                        (if m=0 then mul V V else literal 0)
  let en := fun m => add (diff (diff (mul (lift p.eg) (x 0 m)) (x 1 m))
                        (mul (lift p.heat) (add (x 2 m) (x 3 m)))) (mul (literal (1/2)) (sq m))
  let dz := mul (literal 20) (prod v2 (x 3) n)
  ![diff (diff (mul (lift p.a00) (x 0 n)) (mul (literal 4) (x 1 n))) (mul (literal 20) (sq n)),
    add (diff (mul (lift p.a10) (x 0 n)) (mul (mul (literal 20) V)
          (add (x 1 n) (mul (lift p.heat) (add (x 2 n) (x 3 n)))))) (mul (literal 20) (prod (x 0) en n)),
    dz, diff (mul (lift p.rate) (prod b (x 2) n)) dz]

theorem rhs_view (p x b n i) : (rhs p x b n i).view =
    rhsBox p (fun i j=>(x i j).view) (fun j=>(b j).view) n i := by
  have iteV (m : ℕ) : (if m=0 then mul (lift p.vol) (lift p.vol) else literal 0).view =
      (if m=0 then boxMul p.vol p.vol else point 0) := by split <;> simp [mul_view]
  fin_cases i <;> simp [rhs,rhsBox,diff_view,add_view,mul_view,iteV]

end HopfSpec.Round2hTaylor.FractionBox
