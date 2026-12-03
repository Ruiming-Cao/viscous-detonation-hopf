import Round2nFrozenLeft

noncomputable section
namespace HopfSpec.LeftFrame
open MixedReport
open private pair den in LeftArcNodes.corrected

/-- Exact residual of the two frozen *linear* rows at the archived Newton center. -/
theorem frozenLeft_center :
    |frozenLeft (nodes 0 0) 0| ≤ 17/10^48 ∧
    |frozenLeft (nodes 0 0) 1| ≤ 216/10^48 := by
  let x (j : Fin 4) : ℚ := ((pair 0).2 j : ℚ)/(den : ℚ)
  let dot (i : Fin 2) : ℚ := frozenLeftCoeff i 0*x 0 + frozenLeftCoeff i 1*x 1 +
    frozenLeftCoeff i 2*x 2 + frozenLeftCoeff i 3*x 3
  have check : |dot 0| ≤ 17/10^48 ∧ |dot 1| ≤ 216/10^48 := by decide +kernel
  have atZero : nodes 0 0 = LeftArcNodes.corrected 0 := by
    have e : nodes 0=TransitionMatching.archivedCenters := by ext i j; simp [nodes,displacement]
    rw [e]
    exact TransitionMatching.archived_old 0
  have agree (i : Fin 2) : frozenLeft (nodes 0 0) i = (dot i : ℝ) := by
    rw [atZero]
    simp only [dot,x,Rat.cast_add,Rat.cast_mul,Rat.cast_div,Rat.cast_intCast]
    rfl
  rw [agree,agree]
  have a := (Rat.cast_le (K:=ℝ)).mpr check.1
  have b := (Rat.cast_le (K:=ℝ)).mpr check.2
  push_cast at a b
  exact ⟨a,b⟩

/-- The outstanding center term is the row applied to the true graph trace. -/
theorem graphRows_center_remainder (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) :
    graphRows b X frozenLeft (nodes 0 0) - frozenLeft (nodes 0 0) =
      -frozenLeft (trace b X (free b (nodes 0 0))) := by
  rw [graphRows,map_sub]
  abel

#print axioms frozenLeft_center
#print axioms graphRows_center_remainder
end HopfSpec.LeftFrame
