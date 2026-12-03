import Round2qDataSample

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.LastRow
open FrozenMatching LeftArc.WeightedBatch

def tailWord (row : ℕ) (j k : Fin 4) : ℚ :=
  rationalWord ((row >>> (64*(4*j.val+k.val))) % 2^64)

def short (q : Row) : ℕ := packedA[q.val]! >>> (64*2690)

theorem tailWord_eq (q : Row) (j k : Fin 4) : tailWord (short q) j k = termQ q j k := by
  unfold tailWord short termQ entry wordAt
  rw [←Nat.shiftRight_add]
  congr 3
  change 64*2690+64*(4*j.val+k.val)=64*(2+4*(672+j.val)+k.val)
  omega

def envelope (r : ℕ) (w : ℚ) : Prop :=
  |(∑ j, ∑ k, tailWord r j k*mid j k)/w - (∑ k, tailWord r 3 k*shiftQ k)/w| +
  (∑ j, ∑ k, |tailWord r j k| *(1/10^20))/w < 3/1000
instance (r : ℕ) (w : ℚ) : Decidable (envelope r w) := inferInstanceAs (Decidable (_ < _))

theorem short_sound (q : Row) (r : ℕ) (hr : short q = r) (verified : envelope r (rowWeight q)) :
    good q := by
  subst r
  simpa only [envelope,tailWord_eq,good,midAction,shiftAction,radius] using verified

theorem apply_good (H : SegmentEndpoints) (p : NodeArray)
    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)| ≤ 1/10^20)
    (q : Row) (g : good q) : |fourJumpAction (recenteredEndpoints H) p q| < (3/1000 : ℝ) := by
  have he := mid_error H p q h
  have v : ((|midAction q - shiftAction q| + radius q : ℚ) : ℝ) < ((3/1000 : ℚ) : ℝ) := by
    unfold good at g
    exact_mod_cast g
  push_cast at v
  rw [four_action_recentered,←cast_shift]
  calc
    _ = |(fourJumpAction H p q - (midAction q : ℝ)) + ((midAction q : ℝ) - (shiftAction q : ℝ))| := by congr 1; ring
    _ ≤ _ := abs_add_le _ _
    _ < _ := by linarith

end HopfSpec.MixedReport.LastRow
