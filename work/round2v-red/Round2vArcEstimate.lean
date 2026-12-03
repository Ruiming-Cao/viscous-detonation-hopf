import Round2vArcGain
import Round2vGainEstimate
noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch LastRow PhysicalMatching

theorem fourAbsRow_le_arcs (z : RowArray) (q : Row) (ε : Fin 4 → ℝ)
    (errors : ∀ j k l, |entryError z j k l| ≤ ε j) :
    fourAbsRow z q ≤ ∑ j : Fin 4, (arcQ q j : ℝ) * ε j := by
  let K (j : Fin 4) : ℝ := (∑ k : Fin 4, |(termQ q j k:ℝ)|) * (nodeWeight (fourArc j).castSucc:ℝ)
  have wp : 0 < (rowWeight q:ℝ) := Rat.cast_pos.mpr (rowWeight_pos q)
  have col (j l : Fin 4) : |fourColumn z q j l| ≤ K j * ε j := by
    have np : 0 ≤ (nodeWeight (fourArc j).castSucc:ℝ) := (Rat.cast_pos.mpr (nodeWeight_pos _)).le
    change |(nodeWeight (fourArc j).castSucc : ℝ) *
      ∑ k : Fin 4, (termQ q j k : ℝ)*entryError z j k l| ≤ _
    rw [abs_mul,abs_of_nonneg np]
    calc
      _ ≤ (nodeWeight (fourArc j).castSucc:ℝ) *
            ∑ k : Fin 4, |(termQ q j k : ℝ)| * ε j := by
        apply mul_le_mul_of_nonneg_left _ np
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        apply Finset.sum_le_sum
        intro k _
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (errors j k l) (abs_nonneg _)
      _ = _ := by rw [←Finset.sum_mul]; dsimp only [K]; ring
  have conv (j : Fin 4) : (arcQ q j : ℝ) = 4*K j/(rowWeight q:ℝ) := by
    simp [arcQ,K]
  unfold fourAbsRow
  calc
    _ ≤ (∑ j : Fin 4, ∑ _ : Fin 4, K j*ε j)/(rowWeight q:ℝ) := by
      apply div_le_div_of_nonneg_right _ wp.le
      exact Finset.sum_le_sum (fun j _ => Finset.sum_le_sum (fun l _ => col j l))
    _ = _ := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro j _
      rw [conv]
      simp
      ring

def arcTol : Fin 4 → ℝ := ![5/10^4,8/10^5,22/10^9,22/10^9]

theorem budget_exact : (∑ j : Fin 4, (arcCap j : ℝ)*arcTol j) = 100962548/10^9 := by
  rw [Fin.sum_univ_four]
  change ((30:ℚ):ℝ)*(5/10^4)+((348:ℚ):ℝ)*(8/10^5)+
    ((29131:ℚ):ℝ)*(22/10^9)+((2612803:ℚ):ℝ)*(22/10^9) = _
  norm_num

end HopfSpec.MixedReport.FourGain
