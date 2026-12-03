import Round2hTaylorFractionPoly
import Round2hDualCheck

namespace HopfSpec.Round2iFast
open Round2hTaylor Round2hTaylor.FractionBox
open private core ja js jc jm from Round2hDualState

abbrev FS := ℕ → FractionBox
abbrev FJ := FS × FS
def jaF (x y : FJ) : FJ := (fun n=>add (x.1 n) (y.1 n),fun n=>add (x.2 n) (y.2 n))
def jsF (x y : FJ) : FJ := (fun n=>diff (x.1 n) (y.1 n),fun n=>diff (x.2 n) (y.2 n))
def jcF (s : FractionBox) (x : FJ) : FJ := (fun n=>mul s (x.1 n),fun n=>mul s (x.2 n))
def jmF (x y : FJ) : FJ := (prod x.1 y.1,fun n=>sum (fun k=> add (mul (x.2 k) (y.1 (n-k)))
    (mul (x.1 k) (y.2 (n-k)))) (n+1))

def derivative (p : Parameters) (x w : Fin 4→FS) (b db : FS) (n : ℕ) (i : Fin 4) : FractionBox :=
  let v := lift p.vol
  let vSq : FJ := (fun k=>if k=0 then mul v v else literal 0,fun _=>literal 0)
  ((core jaF jsF jmF jcF (lift p.a00) (lift p.a10) (lift p.eg) (lift p.heat)
     (mul (literal 2) v) (mul (literal 20) v) (literal 4) (literal 20) (literal (1/2)) (lift p.rate)
     vSq (fun k=>(x k,w k)) (b,db)) i).2 n

theorem derivative_view (p x w b db n i) : (derivative p x w b db n i).view =
  dirRhs p (fun i j=>(x i j).view) (fun i j=>(w i j).view) (fun j=>(b j).view) (fun j=>(db j).view) n i := by
  have cv (k : ℕ) : (if k=0 then mul (lift p.vol) (lift p.vol) else literal 0).view =
      (if k=0 then boxMul p.vol p.vol else point 0) := by split <;> simp [mul_view]
  fin_cases i <;> simp [derivative,dirRhs,core,jaF,jsF,jcF,jmF,ja,
    js,jc,jm,diff_view,add_view,mul_view,cv]

structure FT where
  x : Fin 4 → FS
  r : FS
  b : FS

def FT.view (t : FT) : Table := ⟨fun i n=>(t.x i n).view,fun n=>(t.r n).view,fun n=>(t.b n).view⟩

def baseStep (p : Parameters) (u : FT) (h : ℚ) (n : ℕ) :=
  let f := FractionBox.rhs p u.x u.b n
  let r := mul (neg (u.r 0)) (sum (fun j=>mul (u.x 1 (j+1)) (u.r (n-j))) (n+1))
  let b := mul (literal (-(5/2)/((n:ℚ)+1)))
    (sum (fun j=>mul (mul (literal ((j:ℚ)+1)) (u.r (j+1))) (u.b (n-j))) (n+1))
  decide (∀ i, fits (mul (literal (h/((n:ℚ)+1))) (f i)) (u.x i (n+1)) = true) &&
    fits r (u.r (n+1)) && fits b (u.b (n+1))

theorem baseStep_view (p u h n) : baseStep p u h n=Round2hTaylor.stepCheck p u.view h n := by
  simp only [baseStep,Round2hTaylor.stepCheck,stateNext,FT.view,recipNext,expNext,fits_view,mul_view,
    rhs_view,neg_view,sum_view,literal_view]

def tangentStep (p : Parameters) (u v : FT) (h : ℚ) (n : ℕ) :=
  let rsum := sum (fun j=>mul (u.x 1 (j+1)) (u.r (n-j))) (n+1)
  let drsum := sum (fun j=>add (mul (v.x 1 (j+1)) (u.r (n-j))) (mul (u.x 1 (j+1)) (v.r (n-j)))) (n+1)
  let r := mul (literal (-1)) (add (mul (v.r 0) rsum) (mul (u.r 0) drsum))
  let b := mul (literal (-(5/2)/((n:ℚ)+1))) (sum (fun j=>
    let l := literal ((j:ℚ)+1)
    add (mul (mul l (v.r (j+1))) (u.b (n-j))) (mul (mul l (u.r (j+1))) (v.b (n-j)))) (n+1))
  decide (∀ i, fits (mul (literal (h/((n:ℚ)+1))) (derivative p u.x v.x u.b v.b n i)) (v.x i (n+1)) = true) &&
    fits r (v.r (n+1)) && fits b (v.b (n+1))

theorem tangentStep_view (p u v h n) : tangentStep p u v h n=dirStepCheck p u.view v.view h n := by
  simp only [tangentStep,dirStepCheck,dirStateNext,FT.view,invDirNext,expDirNext,fits_view,mul_view,
    derivative_view,sum_view,literal_view,add_view]

#print axioms tangentStep_view
end HopfSpec.Round2iFast
