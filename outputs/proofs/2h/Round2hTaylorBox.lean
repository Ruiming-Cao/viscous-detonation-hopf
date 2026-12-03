import QuadraticTaylorState
import HopfSpec.TaylorBounds

open scoped BigOperators
namespace HopfSpec.Round2hTaylor
open MovingTaylor
abbrev Series := ℕ → QInterval
def point (a : ℚ) : QInterval := ⟨(a,a),le_rfl⟩
theorem point_ok (a : ℚ) : encloses (point a) (a:ℝ) := ⟨le_rfl,le_rfl⟩

def sub (a b : QInterval) := boxAdd a (boxNeg b)
theorem sub_ok {a b x y} (hx : encloses a x) (hy : encloses b y) : encloses (sub a b) (x-y) := by
  simpa only [sub_eq_add_neg] using boxAdd_sound hx (boxNeg_sound hy)

def sums (f : ℕ → QInterval) : ℕ → QInterval
  | 0 => point 0
  | n+1 => boxAdd (sums f n) (f n)

theorem sums_ok {F : ℕ → QInterval} {f : ℕ → ℝ} (n : ℕ)
    (hf : ∀ j < n, encloses (F j) (f j)) : encloses (sums F n) (∑ j ∈ Finset.range n,f j) := by
  induction n with
  | zero => simpa only [sums,Finset.sum_range_zero,Rat.cast_zero] using point_ok 0
  | succ n ih =>
    rw [sums,Finset.sum_range_succ]
    exact boxAdd_sound (ih (fun j hj=>hf j (Nat.lt_succ_of_lt hj))) (hf n (Nat.lt_succ_self n))

def conv (X Y : Series) (n : ℕ) := sums (fun j=>boxMul (X j) (Y (n-j))) (n+1)

theorem conv_ok {X Y : Series} {x y : Sequence} (n : ℕ)
    (hx : ∀ j ≤ n,encloses (X j) (x j)) (hy : ∀ j ≤ n,encloses (Y j) (y j)) :
    encloses (conv X Y n) (convolution x y n) :=
  sums_ok _ fun j hj=>boxMul_sound (hx j (by omega)) (hy _ (Nat.sub_le _ _))

structure Parameters where
  vol : QInterval
  heat : QInterval
  eg : QInterval
  a00 : QInterval
  a10 : QInterval
  rate : QInterval
  gap : QInterval

structure Valid (p : Parameters) : Prop where
  vol : encloses p.vol (zndVolume 0)
  heat : encloses p.heat HopfSpec.heat
  eg : encloses p.eg MovingField.eg
  a00 : encloses p.a00 MovingField.a00
  a10 : encloses p.a10 MovingField.a10
  rate : encloses p.rate (HopfSpec.rate leftParam)
  gap : encloses p.gap constantGap

def rhsBox (p : Parameters) (x : Fin 4 → Series) (b : Series) (n : ℕ) : Fin 4 → QInterval :=
  let V := p.vol
  let sq := conv (x 0) (x 0)
  let v2 := fun m => boxAdd (boxAdd (sq m) (boxMul (boxMul (point 2) V) (x 0 m)))
                        (if m=0 then boxMul V V else point 0)
  let en := fun m => boxAdd (sub (sub (boxMul p.eg (x 0 m)) (x 1 m))
                        (boxMul p.heat (boxAdd (x 2 m) (x 3 m)))) (boxMul (point (1/2)) (sq m))
  let dz := boxMul (point 20) (conv v2 (x 3) n)
  ![sub (sub (boxMul p.a00 (x 0 n)) (boxMul (point 4) (x 1 n))) (boxMul (point 20) (sq n)),
    boxAdd (sub (boxMul p.a10 (x 0 n)) (boxMul (boxMul (point 20) V)
          (boxAdd (x 1 n) (boxMul p.heat (boxAdd (x 2 n) (x 3 n)))))) (boxMul (point 20) (conv (x 0) en n)),
    dz, sub (boxMul p.rate (conv b (x 2) n)) dz]

theorem rhsBox_ok {p : Parameters} (hp : Valid p) {X : Fin 4 → Series} {B : Series}
    {x : Fin 4 → Sequence} {b : Sequence} (n : ℕ)
    (hx : ∀ i j, j≤n → encloses (X i j) (x i j)) (hb : ∀ j≤n,encloses (B j) (b j)) (i : Fin 4) :
    encloses (rhsBox p X B n i) (rhsSeries x b n i) := by
  have sq m (hm:m≤n) := conv_ok m (fun j hj=>hx 0 j (hj.trans hm)) (fun j hj=>hx 0 j (hj.trans hm))
  have heatS m hm := boxMul_sound hp.heat (boxAdd_sound (hx 2 m hm) (hx 3 m hm))
  have scalar (a : ℚ) {T z} (hz : encloses T z) := boxMul_sound (point_ok a) hz
  have v2 m (hm:m≤n) := boxAdd_sound (boxAdd_sound (sq m hm)
    (boxMul_sound (scalar 2 hp.vol) (hx 0 m hm))) (show encloses
      (if m=0 then boxMul p.vol p.vol else point 0) (if m=0 then (zndVolume 0)^2 else 0) by
        split <;> rename_i he
        · simpa only [pow_two] using boxMul_sound hp.vol hp.vol
        · simpa only [Rat.cast_zero] using point_ok 0)
  have en m (hm:m≤n) := boxAdd_sound (sub_ok (sub_ok (boxMul_sound hp.eg (hx 0 m hm)) (hx 1 m hm)) (heatS m hm))
                              (scalar (1/2) (sq m hm))
  have dz := scalar 20 (conv_ok n v2 (hx 3))
  fin_cases i
  · simpa [rhsBox,rhsSeries] using sub_ok (sub_ok (boxMul_sound hp.a00 (hx 0 n le_rfl)) (scalar 4 (hx 1 n le_rfl))) (scalar 20 (sq n le_rfl))
  · simpa [rhsBox,rhsSeries] using boxAdd_sound (sub_ok (boxMul_sound hp.a10 (hx 0 n le_rfl)) (boxMul_sound (scalar 20 hp.vol) (boxAdd_sound (hx 1 n le_rfl) (heatS n le_rfl)))) (scalar 20 (conv_ok n (hx 0) en))
  · simpa [rhsBox,rhsSeries] using dz
  · simpa [rhsBox,rhsSeries] using sub_ok (boxMul_sound hp.rate (conv_ok n hb (hx 2))) dz

def recipNext (E R : Series) (n : ℕ) := boxMul (boxNeg (R 0))
  (sums (fun j=>boxMul (E (j+1)) (R (n-j))) (n+1))

def expNext (R B : Series) (n : ℕ) := boxMul (point (-(5/2)/((n:ℚ)+1)))
  (sums (fun j=>boxMul (boxMul (point ((j:ℚ)+1)) (R (j+1))) (B (n-j))) (n+1))

#print axioms rhsBox_ok
end HopfSpec.Round2hTaylor
