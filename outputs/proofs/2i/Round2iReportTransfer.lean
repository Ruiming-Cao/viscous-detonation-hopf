import Round2hPhysicalCaps

noncomputable section
open Set
namespace HopfSpec.PhysicalMatching
open FrozenMatching
open private capQ_eq from QuadraticReportCaps

theorem capQ_real (b : Fin 2) (i : Fin 256) (k : Fin 4) :
    (QuadraticReport.capQ b i k:ℝ) = errorCap b i k := by
  rw [capQ_eq]
  push_cast
  rfl

/-- A new signed scalar interval can be certified against the previous absolute
    cap by checking its two rational endpoints. -/
theorem center_cap_of_enclosure {i k} {a l u : ℚ} {w : ℝ}
    (h : w∈Icc (l:ℝ) (u:ℝ))
    (ok : -(a*QuadraticReport.capQ 0 i k) ≤ l ∧ u ≤ a*QuadraticReport.capQ 0 i k) :
    |w|≤(a:ℝ)*errorCap 0 i k := by
  obtain ⟨hl,hu⟩ := ok
  have dl := (Rat.cast_le (K:=ℝ)).mpr hl
  have du := (Rat.cast_le (K:=ℝ)).mpr hu
  simp only [Rat.cast_neg,Rat.cast_mul,capQ_real] at dl du
  exact abs_le.mpr ⟨dl.trans h.1,h.2.trans du⟩

/-- An entire Jacobian row is bounded on the input box. The four directions
    may take independent values within their respective signed intervals. -/
theorem derivative_cap_of_enclosure {i k} {b : ℚ} {l u : Fin 4 → ℚ} {d : Fin 4 → ℝ}
    (h : ∀ j, d j∈Icc (l j:ℝ) (u j:ℝ))
    (ok : (∑ j, max (-(l j)) (u j))*nodeWeight (src i) ≤ b*QuadraticReport.capQ 1 i k) :
    (∑ j, |d j|)* (nodeWeight (src i):ℝ) ≤ (b:ℝ)*errorCap 1 i k := by
  have du := (Rat.cast_le (K:=ℝ)).mpr ok
  simp only [Rat.cast_mul,Rat.cast_sum,Rat.cast_max,Rat.cast_neg,capQ_real] at du
  apply le_trans _ du
  apply mul_le_mul_of_nonneg_right _ (Rat.cast_nonneg.mpr (nodeWeight_pos _).le)
  apply Finset.sum_le_sum
  intro j _
  apply abs_le.mpr
  constructor
  · linarith only [(h j).1,le_max_left (-(l j:ℝ)) (u j:ℝ)]
  · exact (h j).2.trans (le_max_right ..)

#print axioms center_cap_of_enclosure
#print axioms derivative_cap_of_enclosure
end HopfSpec.PhysicalMatching
