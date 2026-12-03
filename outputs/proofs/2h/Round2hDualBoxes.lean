import Round2hDualIgnition
import Round2hTaylorBox

namespace HopfSpec.Round2hTaylor
open MovingTaylor

/-- First derivative components of the two scalar jet elementary functions. -/
def invDirZero (r w : QInterval) :=
  boxMul (boxMul (boxMul (point (-1)) r) r) w

def expDirZero (a : ℚ) (b dr : QInterval) := boxMul b (boxMul (point (-a)) dr)

def invDirNext (e de r dr : Series) (n : ℕ) :=
  let s := sums (fun k => boxMul (e (k+1)) (r (n-k))) (n+1)
  let ds := sums (fun k => boxAdd (boxMul (de (k+1)) (r (n-k)))
    (boxMul (e (k+1)) (dr (n-k)))) (n+1)
  boxMul (point (-1)) (boxAdd (boxMul (dr 0) s) (boxMul (r 0) ds))

def expDirNext (a : ℚ) (r dr b db : Series) (n : ℕ) :=
  let t := sums (fun k =>
    let l := point ((k:ℚ)+1)
    boxAdd (boxMul (boxMul l (dr (k+1))) (b (n-k)))
      (boxMul (boxMul l (r (k+1))) (db (n-k)))) (n+1)
  boxMul (point (-a/((n:ℚ)+1))) t

theorem invDirZero_sound {R W r w} (hr : encloses R r) (hw : encloses W w) :
    encloses (invDirZero R W) ((-1*r*r)*w) := by
  simpa [invDirZero] using boxMul_sound (boxMul_sound (boxMul_sound (point_ok (-1)) hr) hr) hw

theorem expDirZero_sound (a : ℚ) {B D b d} (hb : encloses B b) (hd : encloses D d) :
    encloses (expDirZero a B D) (b*(-(a:ℝ)*d)) := by
  simpa [expDirZero] using boxMul_sound hb (boxMul_sound (point_ok (-a)) hd)

theorem invDirNext_sound {E W R D : Series} {e w r d : Sequence} (n : ℕ)
    (he : ∀ k≤n+1, encloses (E k) (e k)) (hw : ∀ k≤n+1, encloses (W k) (w k))
    (hr : ∀ k≤n, encloses (R k) (r k)) (hd : ∀ k≤n, encloses (D k) (d k)) :
    encloses (invDirNext E W R D n) (invDualStep e w r d n) := by
  apply boxMul_sound (by simpa using point_ok (-1))
  apply boxAdd_sound
  · apply boxMul_sound (hd 0 (Nat.zero_le _))
    exact sums_ok _ fun k hk => boxMul_sound (he _ (by omega)) (hr _ (Nat.sub_le _ _))
  · apply boxMul_sound (hr 0 (Nat.zero_le _))
    exact sums_ok _ fun k hk => boxAdd_sound
      (boxMul_sound (hw _ (by omega)) (hr _ (Nat.sub_le _ _)))
      (boxMul_sound (he _ (by omega)) (hd _ (Nat.sub_le _ _)))

theorem expDirNext_sound (a : ℚ) {R D B V : Series} {r d b v : Sequence} (n : ℕ)
    (hr : ∀ k≤n+1, encloses (R k) (r k)) (hd : ∀ k≤n+1, encloses (D k) (d k))
    (hb : ∀ k≤n, encloses (B k) (b k)) (hv : ∀ k≤n, encloses (V k) (v k)) :
    encloses (expDirNext a R D B V n) (expDualStep a r d b v n) := by
  apply boxMul_sound (by simpa using point_ok (-a/((n:ℚ)+1)))
  apply sums_ok
  intro k hk
  have l : encloses (point ((k:ℚ)+1)) ((k:ℝ)+1) := by simpa using point_ok ((k:ℚ)+1)
  exact boxAdd_sound
    (boxMul_sound (boxMul_sound l (hd _ (by omega))) (hb _ (Nat.sub_le _ _)))
    (boxMul_sound (boxMul_sound l (hr _ (by omega))) (hv _ (Nat.sub_le _ _)))

#print axioms invDirNext_sound
#print axioms expDirNext_sound
end HopfSpec.Round2hTaylor
