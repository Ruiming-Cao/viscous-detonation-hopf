import Round2vGain
open scoped BigOperators
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch LastRow

def arcCap : Fin 4 → ℚ := ![30,348,29131,2612803]
def arcQ (q : Row) (j : Fin 4) : ℚ :=
  4*((∑ k : Fin 4, |termQ q j k|)*nodeWeight (fourArc j).castSucc)/rowWeight q
def arcGood (q : Row) : Prop := ∀ j, arcQ q j ≤ arcCap j

def shortArcGood (r : ℕ) (w : ℚ) : Prop := ∀ j : Fin 4,
  4*((∑ k : Fin 4, |tailWord r j k|)*nodeWeight 672)/w ≤ arcCap j
instance (r : ℕ) (w : ℚ) : Decidable (shortArcGood r w) :=
  inferInstanceAs (Decidable (∀ _ : Fin 4, _))

theorem arc_sound (q : Row) (r : ℕ) (h : short q = r)
    (passed : shortArcGood r (rowWeight q)) : arcGood q := by
  have wt : ∀ j : Fin 4, nodeWeight (fourArc j).castSucc = nodeWeight 672 := by decide +kernel
  subst r
  simpa only [shortArcGood,arcGood,arcQ,tailWord_eq,wt] using passed

end HopfSpec.MixedReport.FourGain
