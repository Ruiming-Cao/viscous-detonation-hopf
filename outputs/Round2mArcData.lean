import Round2hTaylorPhysical
import Round2hStrict671
import Round2jCoverage

namespace HopfSpec.Round2mArc
open FrozenMatching Round2hTaylor
def index18 (i : Fin 18) : Fin 256 := MixedReport.batchIndex 23 (by decide) i
def cOrder (i : Fin 18) : Nat := if i=0 ∨ i=11 ∨ i=15 then 16 else 14
def cWords : Array Nat := packed_f64_rows "../work/round2m-center-table.bin" 144 2448
def words : Array Nat := packed_f64_rows "../work/round2m-variation-table.bin" 144 9360
def cStages : Array Nat := packed_f64_rows "../work/round2m-center-stages.bin" 144 288
def vStages : Array Nat := packed_f64_rows "../work/round2m-variation-stages.bin" 144 1440
def row (i : Fin 18) (s : Fin 8) : Nat := 8*i.val+s.val
def cSeriesWord (i : Fin 18) (s : Fin 8) (b : Fin 2) (k : Nat) : Nat :=
  (cWords[row i s]! >>> (384*34*(6*b.val+k))) % 2^(384*34)
def seriesWord (i : Fin 18) (s : Fin 8) (b : Fin 2) (t k : Nat) : Nat :=
  (words[row i s]! >>> (384*26*(30*b.val+6*t+k))) % 2^(384*26)
def cTick (i : Fin 18) (s : Fin 8) (b : Fin 2) (k n d : Nat) : ℤ :=
  let u : Nat := (cSeriesWord i s b k >>> (384*(2*n+d)))%2^384
  (u:ℤ)-2^383
def tick (i : Fin 18) (s : Fin 8) (b : Fin 2) (t k n d : Nat) : ℤ :=
  let u : Nat := (seriesWord i s b t k >>> (384*(2*n+d)))%2^384
  (u:ℤ)-2^383
def cCell (i : Fin 18) (s : Fin 8) (b : Fin 2) (k n : Nat) : QInterval :=
  Round2hStrict671.hull ((cTick i s b k n 0:ℚ)/2^320) ((cTick i s b k n 1:ℚ)/2^320)
def cell (i : Fin 18) (s : Fin 8) (b : Fin 2) (t k n : Nat) : QInterval :=
  Round2hStrict671.hull ((tick i s b t k n 0:ℚ)/2^320) ((tick i s b t k n 1:ℚ)/2^320)
def cTable (i : Fin 18) (s : Fin 8) (b : Fin 2) : Table :=
  ⟨fun k n=>cCell i s b k.val n,cCell i s b 4,cCell i s b 5⟩
def table (i : Fin 18) (s : Fin 8) (b : Fin 2) : Table :=
  ⟨fun k n=>cell i s b 0 k.val n,cell i s b 0 4,cell i s b 0 5⟩
def dir (i : Fin 18) (s : Fin 8) (b : Fin 2) (j : Fin 4) : Table :=
  ⟨fun k n=>cell i s b (j.val+1) k.val n,cell i s b (j.val+1) 4,cell i s b (j.val+1) 5⟩
def stage (a : Array Nat) (dim : Nat) (i : Fin 18) (s : Fin 8) (b k : Nat) : QInterval :=
  let u := a[row i s]! >>> (576*2*(dim*b+k))
  let q := fun d : Nat => ((((u >>> (576*d))%2^576:Nat):ℤ)-2^575:ℤ)/(2:ℚ)^512
  Round2hStrict671.hull (q 0) (q 1)
def cState (i : Fin 18) (s : Fin 8) (b : Nat) : Box := fun k=>stage cStages 4 i s b k.val
def state (i : Fin 18) (s : Fin 8) (b : Nat) : Box := fun k=>stage vStages 20 i s b k.val
def columns (i : Fin 18) (s : Fin 8) (b : Nat) (j : Fin 4) : Box :=
  fun k=>stage vStages 20 i s b (4+4*k.val+j.val)
end HopfSpec.Round2mArc
