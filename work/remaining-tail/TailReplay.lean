import Round2nFastData

namespace HopfSpec.TailReplay
open Round2hTaylor Round2hTaylor.FractionBox Round2iFast

/-- Each row is one substep, with two branches and 384-bit signed-offset endpoints. -/
def tick (rows : Array ℕ) (terms cols s b t k n d : ℕ) : ℤ :=
  let width := 768 * terms
  let series := (rows[s]! >>> (width*(6*(cols*b+t)+k))) % 2^width
  let word : ℕ := (series >>> (384*(2*n+d))) % 2^384
  (word:ℤ)-2^383

def cell (f : ℕ → ℕ → ℕ → ℤ) (k n : ℕ) : QInterval :=
  Round2hStrict671.hull ((f k n 0 : ℚ)/2^320) ((f k n 1 : ℚ)/2^320)

def table (f : ℕ → ℕ → ℕ → ℤ) : Table :=
  ⟨fun k n => cell f k.val n,cell f 4,cell f 5⟩

theorem table_view (f : ℕ → ℕ → ℕ → ℤ) : (Round2nArc.fromTicks f).view = table f := by
  simp [Round2nArc.fromTicks,FT.view,Round2nArc.grid_view,table,cell]
  exact ⟨rfl,rfl⟩

def stage (rows : Array ℕ) (dim s b k : ℕ) : QInterval :=
  let u := rows[s]! >>> (1152*(dim*b+k))
  let q (d : ℕ) : ℚ := ((((u >>> (576*d))%2^576:ℕ):ℤ)-2^575:ℤ)/(2:ℚ)^512
  Round2hStrict671.hull (q 0) (q 1)

def square (rows : Array ℕ) (terms cols s b t n : ℕ) : FractionBox :=
  let pair := rows[s]! >>> (1536*(terms*(cols*b+t)+n))
  let side (d : ℕ) := (((pair >>> (768*d))%2^768:ℕ):ℤ)-2^767
  Round2nArc.grid (side 0) (side 1) 640

end HopfSpec.TailReplay
