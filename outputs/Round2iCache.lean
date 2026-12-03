import Round2iFastData

namespace HopfSpec.Round2iArc
open Round2iFast Round2hTaylor Round2hTaylor.FractionBox FrozenMatching
set_option exponentiation.threshold 1024
deriving instance DecidableEq for FractionBox

def squareWords : Array Nat := packed_f64_rows "../work/round2i-square-cache.bin" 32 4560
def squareTick (s : Fin 32) (b : Fin 2) (t n d : ℕ) : ℤ :=
  let series := (squareWords[s.val]! >>> (768*38*(5*b.val+t)))%2^(768*38)
  let v : ℕ := (series >>> (768*(2*n+d)))%2^768
  (v:ℤ)-2^767
def storedSquare (s : Fin 32) (b : Fin 2) (t n : ℕ) : FractionBox :=
  let a := squareTick s b t n 0
  let c := squareTick s b t n 1
  ⟨min a c,max a c,2^640,by decide,(min_le_left _ _).trans (le_max_left _ _)⟩

def primalSquare (s : Fin 32) (b : Fin 2) : FS := prod ((fast s b 0).x 0) ((fast s b 0).x 0)
def dirSquare (s : Fin 32) (b : Fin 2) (j : Fin 4) : FS :=
  let u := ((fast s b 0).x 0,(fast s b (j.val+1)).x 0)
  (jmF u u).2

def early (s : Fin 32) (b : Fin 2) (t : ℕ) (rest : FS) : FS :=
  fun n=>if n<19 then storedSquare s b t n else rest n

theorem early_eq {s b t rest} (proof : ∀ n : Fin 19,storedSquare s b t n.val=rest n.val) :
    early s b t rest=rest := by
  funext n
  unfold early
  split
  · rename_i h; exact proof ⟨n,h⟩
  · rfl

private def body {A S : Type} (add sub mul : A→A→A) (scale : S→A→A)
    (a00 a10 eg q twoV twentyV four twenty half rate : S) (vSq sq : A)
    (x : Fin 4→A) (b : A) : Fin 4→A :=
  let u := x 0
  let e := x 1
  let z := x 2
  let j := x 3
  let v2 := add (add sq (scale twoV u)) vSq
  let qz := scale q (add z j)
  let en := add (sub (sub (scale eg u) e) qz) (scale half sq)
  let dz := scale twenty (mul v2 j)
  ![sub (sub (scale a00 u) (scale four e)) (scale twenty sq),
    add (sub (scale a10 u) (scale twentyV (add e qz))) (scale twenty (mul u en)),
    dz,sub (scale rate (mul b z)) dz]

def rhsWith (p : Parameters) (u : FT) (sq : FS) (n : ℕ) : Fin 4→FractionBox :=
  let v:=lift p.vol
  fun i=>body (fun x y k=>add (x k) (y k)) (fun x y k=>diff (x k) (y k)) prod
    (fun a x k=>mul a (x k)) (lift p.a00) (lift p.a10) (lift p.eg) (lift p.heat)
    (mul (literal 2) v) (mul (literal 20) v) (literal 4) (literal 20) (literal (1/2)) (lift p.rate)
    (fun k=>if k=0 then mul v v else literal 0) sq u.x u.b i n

def derivativeWith (p : Parameters) (u v : FT) (sq dsq : FS) (n : ℕ) : Fin 4→FractionBox :=
  let V:=lift p.vol
  let vSq : FJ := (fun k=>if k=0 then mul V V else literal 0,fun _=>literal 0)
  fun i=>(body jaF jsF jmF jcF (lift p.a00) (lift p.a10) (lift p.eg) (lift p.heat)
    (mul (literal 2) V) (mul (literal 20) V) (literal 4) (literal 20) (literal (1/2)) (lift p.rate)
    vSq (sq,dsq) (fun i=>(u.x i,v.x i)) (u.b,v.b) i).2 n

def baseWith (p : Parameters) (u : FT) (sq : FS) (h : ℚ) (n : ℕ) :=
  let f := rhsWith p u sq n
  let r := mul (neg (u.r 0)) (sum (fun j=>mul (u.x 1 (j+1)) (u.r (n-j))) (n+1))
  let b := mul (literal (-(5/2)/((n:ℚ)+1)))
    (sum (fun j=>mul (mul (literal ((j:ℚ)+1)) (u.r (j+1))) (u.b (n-j))) (n+1))
  decide (∀ i, fits (mul (literal (h/((n:ℚ)+1))) (f i)) (u.x i (n+1)) = true) &&
    fits r (u.r (n+1)) && fits b (u.b (n+1))

def tangentWith (p : Parameters) (u v : FT) (sq dsq : FS) (h : ℚ) (n : ℕ) :=
  let rsum := sum (fun j=>mul (u.x 1 (j+1)) (u.r (n-j))) (n+1)
  let drsum := sum (fun j=>add (mul (v.x 1 (j+1)) (u.r (n-j))) (mul (u.x 1 (j+1)) (v.r (n-j)))) (n+1)
  let r := mul (literal (-1)) (add (mul (v.r 0) rsum) (mul (u.r 0) drsum))
  let b := mul (literal (-(5/2)/((n:ℚ)+1))) (sum (fun j=>
    let l := literal ((j:ℚ)+1)
    add (mul (mul l (v.r (j+1))) (u.b (n-j))) (mul (mul l (u.r (j+1))) (v.b (n-j)))) (n+1))
  decide (∀ i, fits (mul (literal (h/((n:ℚ)+1))) (derivativeWith p u v sq dsq n i)) (v.x i (n+1)) = true) &&
    fits r (v.r (n+1)) && fits b (v.b (n+1))


def cachedBase (s : Fin 32) (b : Fin 2) (n : ℕ) :=
  baseWith physical (fast s b 0) (early s b 0 (primalSquare s b)) (1/128) n

def cachedDir (s : Fin 32) (b : Fin 2) (j : Fin 4) (n : ℕ) :=
  tangentWith physical (fast s b 0) (fast s b (j.val+1)) (early s b 0 (primalSquare s b))
    (early s b (j.val+1) (dirSquare s b j)) (1/128) n

theorem cachedBase_eq {s b} (h : ∀ n : Fin 19,storedSquare s b 0 n=primalSquare s b n) (n : ℕ) :
    cachedBase s b n = passBase s b n := by
  have same (p : Parameters) (a : FT) : rhsWith p a (prod (a.x 0) (a.x 0)) n = FractionBox.rhs p a.x a.b n := by
    funext i
    fin_cases i <;> rfl
  rw [cachedBase,early_eq h]
  simp only [passBase,baseWith,baseStep,primalSquare,same]
theorem cachedDir_eq {s b j} (hp : ∀ n : Fin 19,storedSquare s b 0 n=primalSquare s b n)
    (hd : ∀ n : Fin 19,storedSquare s b (j.val+1) n=dirSquare s b j n) (n : ℕ) :
    cachedDir s b j n = passDir s b j n := by
  rw [cachedDir,early_eq hp,early_eq hd]
  rfl

#print axioms cachedBase_eq
#print axioms cachedDir_eq
end HopfSpec.Round2iArc
