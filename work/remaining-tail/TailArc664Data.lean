import TailReplay
namespace HopfSpec.TailArc664
open Round2hTaylor Round2jEngine Round2hTaylor.FractionBox FrozenMatching
def centerWords : Array Nat := packed_f64_rows "data/664-center-table.bin" 8 2736
def centerStages : Array Nat := packed_f64_rows "data/664-center-stages.bin" 8 288
def centerSquares : Array Nat := packed_f64_rows "data/664-center-squares.bin" 8 912
def variationWords : Array Nat := packed_f64_rows "data/664-variation-table.bin" 16 6480
def variationStages : Array Nat := packed_f64_rows "data/664-variation-stages.bin" 16 1440
def variationSquares : Array Nat := packed_f64_rows "data/664-variation-squares.bin" 16 2160

def cTick (s : Fin 8) (b : Fin 2) := TailReplay.tick centerWords 19 1 s.val b.val 0
def tick (s : Fin 16) (b : Fin 2) (t : ℕ) := TailReplay.tick variationWords 9 5 s.val b.val t
def cCell (s : Fin 8) (b : Fin 2) := TailReplay.cell (cTick s b)
def cell (s : Fin 16) (b : Fin 2) (t : ℕ) := TailReplay.cell (tick s b t)
def cTable (s : Fin 8) (b : Fin 2) := TailReplay.table (cTick s b)
def table (s : Fin 16) (b : Fin 2) := TailReplay.table (tick s b 0)
def dir (s : Fin 16) (b : Fin 2) (j : Fin 4) := TailReplay.table (tick s b (j.val+1))
def cState (s : Fin 8) (b : ℕ) : Box := fun k => TailReplay.stage centerStages 4 s.val b k.val
def state (s : Fin 16) (b : ℕ) : Box := fun k => TailReplay.stage variationStages 20 s.val b k.val
def columns (s : Fin 16) (b : ℕ) (j : Fin 4) : Box :=
  fun k => TailReplay.stage variationStages 20 s.val b (4+4*k.val+j.val)
def fc (s : Fin 8) (b : Fin 2) := Round2nArc.fromTicks (cTick s b)
def fv (s : Fin 16) (b : Fin 2) (t : ℕ) := Round2nArc.fromTicks (tick s b t)
def csq (s : Fin 8) (b : Fin 2) := TailReplay.square centerSquares 19 1 s.val b.val 0
def vsq (s : Fin 16) (b : Fin 2) (t : ℕ) := TailReplay.square variationSquares 9 5 s.val b.val t
def cc (s : Fin 8) (b : Fin 2) := bc physical (fc s b) (csq s b) (1/32) 19
def vc (s : Fin 16) (b : Fin 2) := bc physical (fv s b 0) (vsq s b 0) (1/64) 9
def tangent (s : Fin 16) (b : Fin 2) (j : Fin 4) := dc physical (fv s b 0) (fv s b (j.val+1))
  (vsq s b 0) (vsq s b (j.val+1)) (1/64) 9

theorem center_sound {s b N} (c : ∀ m : Fin 19, csq s b m = sq (fc s b) m)
    (ini : initialCheck physical (cTable s b) 16 64 = true) (ch : ∀ n : Fin N, cc s b n=true) :
    Round2hTaylor.check physical (cTable s b) (1/32) 16 64 N = true := by
  have e : (fc s b).view=cTable s b := TailReplay.table_view _
  rw [←e] at ini ⊢
  exact base_verified c ini ch

theorem variation_sound {s b N} (c : ∀ m : Fin 9, vsq s b 0 m=sq (fv s b 0) m)
    (d : ∀ j : Fin 4, ∀ m : Fin 9, vsq s b (j.val+1) m=dsq (fv s b 0) (fv s b (j.val+1)) m)
    (ini : initialCheck physical (table s b) 16 64=true)
    (di : ∀ j, dirInitialCheck (table s b) (dir s b j)=true)
    (ch : ∀ n : Fin N, vc s b n=true) (dh : ∀ n : Fin N, ∀ j,tangent s b j n=true) :
    dualCheck physical (table s b) (dir s b) (1/64) 16 64 N=true := by
  have e : (fv s b 0).view=table s b := TailReplay.table_view _
  have move : (fun j : Fin 4 => (fv s b (j.val+1)).view)=dir s b := funext fun _ => TailReplay.table_view _
  rw [←e,←move] at di ⊢
  rw [←e] at ini
  exact dual_verified c d (base_verified c ini ch) di dh
end HopfSpec.TailArc664
