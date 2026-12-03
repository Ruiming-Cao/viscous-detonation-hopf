import Round2uFrozenBasis

noncomputable section
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch FrozenMatching LeftFrame

/-- The two left boundary rows extracted from the archived CSC matrix, in input-axis order. -/
def leftWords : Fin 2 → Fin 4 → Nat :=
  ![![0x3fc89ba9eab0f2a9,0x3fe98efdcc9ffea8,0x3fd820db69c8d730,0x3fdb606363cff58e],
    ![0,0,0xbfd3d3239c1312a6,0x3fee6d11cf63cbbf]]

theorem left_words_eq : ∀ r c, rationalWord (leftWords r c) = frozenLeftCoeff r c := by
  decide +kernel

private theorem left_axis (r : Fin 2) (c : Fin 4) (w : ℝ) :
    frozenLeft (Pi.single c w) r = (frozenLeftCoeff r c : ℝ)*w := by
  fin_cases c <;> simp [frozenLeft,Pi.single_apply]

theorem left_single (q j : Row) :
    frozenMap (injectLeft (frozenLeft (displacement (Pi.single j 1) 0))) q =
    ((left q (node j) (axis j)*nodeWeight (node j)/rowWeight q : ℚ) : ℝ) := by
  rw [frozenMap_injectLeft,displacement_single]
  by_cases hn : node j = 0
  · simp only [if_pos hn.symm, left_axis, left, if_pos hn, Rat.cast_div, Rat.cast_mul,
      Rat.cast_add]
    ring
  · simp [left, hn, Ne.symm hn]

theorem boundary_single (q j : Row) :
    scaledBoundaryTrial (Pi.single j 1) q =
    ((right q (node j) (axis j)*nodeWeight (node j)/rowWeight q : ℚ) : ℝ) := by
  simp only [scaledBoundaryTrial,boundaryTrial,displacement_single]
  by_cases h : node j = 672
  · have k : node j ≠ 676 := by rw [h]; decide
    generalize e : axis j = c
    fin_cases c <;> simp [right,h,k,Ne.symm k,Pi.single_apply]
  · by_cases k : node j = 676
    · generalize e : axis j = c
      fin_cases c <;> simp [right,h,k,Ne.symm h,Pi.single_apply]
    · simp [right,h,k,Ne.symm h,Ne.symm k]

#print axioms left_words_eq
#print axioms left_single
#print axioms boundary_single
end HopfSpec.MixedReport.FrozenRows
