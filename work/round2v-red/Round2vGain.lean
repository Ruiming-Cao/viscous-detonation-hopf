import Round2qDataCore
import Round2oLeftGainCore
open scoped BigOperators
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch LastRow

def gainQ (q : Row) : ℚ :=
  4*(∑ j : Fin 4, ∑ k : Fin 4, |termQ q j k| *nodeWeight (fourArc j).castSucc)/rowWeight q

def shortGain (r : ℕ) (w : ℚ) : ℚ :=
  4*((∑ j : Fin 4, ∑ k : Fin 4, |tailWord r j k|)*nodeWeight 672)/w

private theorem fourWeights : ∀ j : Fin 4, nodeWeight (fourArc j).castSucc = nodeWeight 672 := by
  decide +kernel

theorem gainQ_short (q : Row) (r : ℕ) (h : short q = r) :
    gainQ q = shortGain r (rowWeight q) := by
  subst r
  simp only [gainQ,shortGain,tailWord_eq,fourWeights,Finset.sum_mul]

theorem gain_at_2705 : gainQ 2705 =
    (330212636041126228097015939406380578323:ℚ)/125472485707114604855273350758400 := by
  rw [gainQ_short 2705 _ rfl]
  decide +kernel

end HopfSpec.MixedReport.FourGain
