import Round2hTaylorPhysical
import Round2hTrace671

namespace HopfSpec.Round2hTaylor.Arc671
open FrozenMatching Round2hTrace
def words : Array ℕ := packed_f64_rows "../work/round2h-671-all-taylor.bin" 384 276
def tick (s : Fin 32) (b : Fin 2) (k n d : ℕ) : ℤ :=
  let row := words[12*s.val+6*b.val+k]!
  let w : ℕ := (row >>> (384*(2*n+d)))%2^384
  (w:ℤ)-2^383
def hull (a b : ℚ) : QInterval := ⟨(min a b,max a b),(min_le_left _ _).trans (le_max_left _ _)⟩
def cell (s : Fin 32) (b : Fin 2) (k n : ℕ) :=
  hull ((tick s b k n 0:ℚ)/2^320) ((tick s b k n 1:ℚ)/2^320)
def table (s : Fin 32) (b : Fin 2) : Table := ⟨fun k n=>cell s b k.val n,cell s b 4,cell s b 5⟩
def saved (s : Fin 32) (stage : ℕ) (i : Fin 4) : QInterval :=
  hull (endpointQ centerRows s.val stage i.val 0) (endpointQ centerRows s.val stage i.val 1)
def out (s : Fin 32) := saved s 3
end HopfSpec.Round2hTaylor.Arc671
