import Round2jEngine
import Round2mArcData

namespace HopfSpec.Round2mArc
open Round2hTaylor Round2hTaylor.FractionBox Round2jEngine Round2iFast FrozenMatching
set_option exponentiation.threshold 1024

def grid (a b : ℤ) (k : ℕ) : FractionBox :=
  ⟨min a b,max a b,2^k,by positivity,(min_le_left _ _).trans (le_max_left _ _)⟩
theorem grid_view (a b : ℤ) (k : ℕ) :
    (grid a b k).view = Round2hStrict671.hull ((a:ℚ)/2^k) ((b:ℚ)/2^k) := by
  apply NonemptyInterval.ext
  simp only [grid,FractionBox.view,Round2hStrict671.hull,Int.cast_min,Int.cast_max,Nat.cast_pow,Nat.cast_ofNat,
    min_div_div_right (by positivity : (0:ℚ)≤2^k),max_div_div_right (by positivity : (0:ℚ)≤2^k)]

def fromTicks (f : ℕ→ℕ→ℕ→ℤ) : FT :=
  let v k n := grid (f k n 0) (f k n 1) 320
  ⟨fun i n=>v i.val n,v 4,v 5⟩

def fc (i s b) := fromTicks (cTick i s b)
def fv (i s b t) := fromTicks (tick i s b t)
theorem fc_view (i s b) : (fc i s b).view=cTable i s b := by simp [fc,fromTicks,FT.view,grid_view,cTable,cCell]; exact ⟨rfl,rfl⟩
theorem fv_view (i s b) : (fv i s b 0).view=table i s b := by simp [fv,fromTicks,FT.view,grid_view,table,cell]; exact ⟨rfl,rfl⟩
theorem fd_view (i s b) (j : Fin 4) : (fv i s b (j.val+1)).view=dir i s b j := by simp [fv,fromTicks,FT.view,grid_view,dir,cell]; exact ⟨rfl,rfl⟩

def squareWords : Array ℕ := packed_f64_rows "../work/round2m-squares.bin" 144 3936
def square (i : Fin 18) (s : Fin 8) (b : Fin 2) (offset n : ℕ) : FractionBox :=
  let w := squareWords[row i s]! >>> (1536*(82*b.val+offset+n))
  let side (d : ℕ) := (((w >>> (768*d))%2^768:ℕ):ℤ)-2^767
  grid (side 0) (side 1) 640

def vsq (i s b t) := square i s b (17+13*t)
def cc (i s b n) := bc physical (fc i s b) (square i s b 0) (1/32) 17 n
def vc (i s b n) := bc physical (fv i s b 0) (vsq i s b 0) (1/32) 13 n
def tangent (i s b) (j : Fin 4) (n : ℕ) := dc physical (fv i s b 0) (fv i s b (j.val+1))
  (vsq i s b 0) (vsq i s b (j.val+1)) (1/32) 13 n

theorem center_sound {i s b N} (c : ∀ m : Fin 17,square i s b 0 m=sq (fc i s b) m)
    (init : initialCheck physical (cTable i s b) 16 64=true) (ch : ∀ n : Fin N,cc i s b n=true) :
    Round2hTaylor.check physical (cTable i s b) (1/32) 16 64 N=true := by
  rw [←fc_view] at init ⊢
  exact base_verified c init ch

theorem variation_sound {i s b N}
    (c : ∀ m : Fin 13,vsq i s b 0 m=sq (fv i s b 0) m)
    (d : ∀ j : Fin 4,∀ m : Fin 13,vsq i s b (j.val+1) m=dsq (fv i s b 0) (fv i s b (j.val+1)) m)
    (init : initialCheck physical (table i s b) 16 64=true)
    (di : ∀ j,dirInitialCheck (table i s b) (dir i s b j)=true)
    (ch : ∀ n : Fin N,vc i s b n=true) (dh : ∀ n : Fin N,∀ j,tangent i s b j n=true) :
    dualCheck physical (table i s b) (dir i s b) (1/32) 16 64 N=true := by
  have init' := (fv_view i s b).symm ▸ init
  have base := base_verified c init' ch
  have move : (fun j : Fin 4=>(fv i s b (j.val+1)).view)=dir i s b := funext (fd_view i s b)
  rw [←fv_view,←move] at di ⊢
  exact dual_verified c d base di dh

#print axioms variation_sound
end HopfSpec.Round2mArc
