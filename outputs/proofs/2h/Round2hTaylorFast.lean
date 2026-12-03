import Round2hTaylorFractionPoly

namespace HopfSpec.Round2hTaylor.Arc671
open FractionBox
set_option exponentiation.threshold 1024
def icell (s : Fin 32) (b : Fin 2) (k n : ℕ) : FractionBox :=
  let l := tick s b k n 0
  let u := tick s b k n 1
  ⟨min l u,max l u,2^320,by decide,(min_le_left _ _).trans (le_max_left _ _)⟩
@[simp] theorem icell_view (s b k n) : (icell s b k n).view=cell s b k n := by
  apply NonemptyInterval.ext
  simp [icell,view,cell,hull,min_div_div_right (by positivity : (0:ℚ)≤2^320),
    max_div_div_right (by positivity : (0:ℚ)≤2^320)]
  norm_num

def fastStep (s : Fin 32) (b : Fin 2) (n : ℕ) : Bool :=
  let x := fun (i : Fin 4) j => icell s b i.val j
  let R := icell s b 4
  let B := icell s b 5
  let f := FractionBox.rhs physical x B n
  let fresh := fun i=>mul (literal ((1/128)/((n:ℚ)+1))) (f i)
  let r := mul (neg (R 0)) (sum (fun j=>mul (x 1 (j+1)) (R (n-j))) (n+1))
  let e := mul (literal (-(5/2)/((n:ℚ)+1)))
    (sum (fun j=>mul (mul (literal ((j:ℚ)+1)) (R (j+1))) (B (n-j))) (n+1))
  decide (∀ i, fits (fresh i) (x i (n+1)) = true) && fits r (R (n+1)) && fits e (B (n+1))

theorem fastStep_eq (s b n) : fastStep s b n = stepCheck physical (table s b) (1/128) n := by
  simp only [fastStep,stepCheck,stateNext,table,recipNext,expNext,fits_view,mul_view,
    rhs_view,neg_view,sum_view,literal_view,icell_view]
end HopfSpec.Round2hTaylor.Arc671
