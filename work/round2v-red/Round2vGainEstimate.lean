import Round2vGain
import Round2rDerivativeRows
noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch LastRow PhysicalMatching

def entryError (z : RowArray) (j k l : Fin 4) : ℝ :=
  (fderiv ℝ (physicalEndpoints (fourArc j)) (nodes z (fourArc j).castSucc) (axis l)) k -
    finalBlock j k l

theorem fourAbsRow_le (z : RowArray) (q : Row) {ε : ℝ}
    (errors : ∀ j k l, |entryError z j k l| ≤ ε) :
    fourAbsRow z q ≤ (gainQ q : ℝ) * ε := by
  have wpos : 0 < (rowWeight q : ℝ) := Rat.cast_pos.mpr (rowWeight_pos q)
  let localGain (j : Fin 4) : ℝ :=
    ∑ k : Fin 4, |(termQ q j k : ℝ)| * (nodeWeight (fourArc j).castSucc : ℝ)
  have colBound (j l : Fin 4) : |fourColumn z q j l| ≤ localGain j * ε := by
    have hp : 0 ≤ (nodeWeight (fourArc j).castSucc : ℝ) :=
      (Rat.cast_pos.mpr (nodeWeight_pos _)).le
    change |(nodeWeight (fourArc j).castSucc : ℝ) *
      ∑ k : Fin 4, (termQ q j k : ℝ)*entryError z j k l| ≤ _
    rw [abs_mul,abs_of_nonneg hp]
    calc
      _ ≤ (nodeWeight (fourArc j).castSucc:ℝ) *
           ∑ k : Fin 4, |(termQ q j k : ℝ)| *ε := by
        apply mul_le_mul_of_nonneg_left _ hp
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        apply Finset.sum_le_sum
        intro k _
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (errors j k l) (abs_nonneg _)
      _ = localGain j * ε := by
        simp only [localGain,Finset.sum_mul,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro k _
        ring
  have total : (∑ j : Fin 4, ∑ l : Fin 4, |fourColumn z q j l|) ≤
      4*(∑ j : Fin 4, localGain j)*ε := by
    calc
      _ ≤ ∑ j : Fin 4, ∑ _ : Fin 4, localGain j*ε :=
        Finset.sum_le_sum (fun j _ => Finset.sum_le_sum (fun l _ => colBound j l))
      _ = _ := by
        simp [Finset.sum_mul,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
  have g : (gainQ q : ℝ) = 4*(∑ j : Fin 4, localGain j)/(rowWeight q : ℝ) := by
    simp [gainQ,localGain]
  rw [fourAbsRow,g,div_mul_eq_mul_div]
  exact div_le_div_of_nonneg_right total wpos.le

end HopfSpec.MixedReport.FourGain
