import Round2hTaylorPhysical
import Round2hStrict671

namespace HopfSpec.Round2iArc
open FrozenMatching Round2hTaylor
def words : Array Nat := packed_f64_rows "../work/round2i-671-dual.bin" 32 13680
def seriesWord (s : Fin 32) (b : Fin 2) (t k : Nat) : Nat :=
  (words[s.val]! >>> (384*38*(30*b.val+6*t+k))) % 2^(384*38)
def tick (s : Fin 32) (b : Fin 2) (t k n d : Nat) : ℤ :=
  let word : Nat := (seriesWord s b t k >>> (384*(2*n+d)))%2^384
  (word:ℤ)-2^383
def raw (s : Fin 32) (b : Fin 2) (t : Fin 5) (k n d : Nat) := tick s b t.val k n d
def cell (s : Fin 32) (b : Fin 2) (t k n : Nat) : QInterval :=
  Round2hStrict671.hull ((tick s b t k n 0:ℚ)/2^320) ((tick s b t k n 1:ℚ)/2^320)
def table (s : Fin 32) (b : Fin 2) : Table :=
  ⟨fun k n=>cell s b 0 k.val n,cell s b 0 4,cell s b 0 5⟩
def dir (s : Fin 32) (b : Fin 2) (j : Fin 4) : Table :=
  ⟨fun k n=>cell s b (j.val+1) k.val n,cell s b (j.val+1) 4,cell s b (j.val+1) 5⟩
end HopfSpec.Round2iArc
