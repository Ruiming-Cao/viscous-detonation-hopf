import Round2hLastCenter
import Round2hReuse464

noncomputable section
open Set
namespace HopfSpec.PhysicalMatching
open FrozenMatching LeftArc.WeightedBatch

/-- Start at the first physical quarter after the older certificate ending at ξ=-52. -/
def remainingIndex {n : ℕ} (hn : n≤208) (i : Fin n) : Fin 256 := ⟨48+i.val, by omega⟩

/-- The old contiguous certificate and the certified jump into ξ=0
    leave exactly the center reports on physical quarters 464,...,670. -/
theorem center_after_reuse
    (hc : ∀ j : Fin 207, let i := remainingIndex (by decide) j
      ∀ k : Fin 4, tailJumps endpoint TransitionMatching.archivedCenters i k ∈
        Icc (QuadraticReport.cLo i k:ℝ) (QuadraticReport.cHi i k:ℝ))
    (q : Row) : |prefixJumps endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ)
      ≤ 43207/100000 := by
  apply reuse464_center _ q
  intro i hi k
  by_cases lt : i.val<255
  · let j : Fin 207 := ⟨i.val-48,by omega⟩
    have idx : remainingIndex (by decide) j=i := Fin.ext (by change 48+(i.val-48)=i.val; omega)
    simpa only [idx] using hc j k
  · have last : i=255 := Fin.ext (by change i.val=255; omega)
    subst i
    exact last_center_certified k

/-- In the same construction the 208 whole-box derivative reports, including
    the final quarter, suffice for the weighted derivative error. -/
theorem derivative_after_reuse
    (hd : ∀ j : Fin 208, let i := remainingIndex (by decide) j
      ∀ x, wholeBox i x → ∀ k l, matrixError (fderiv ℝ endpoint x) i k l ∈
        Icc (QuadraticReport.vLo i k l:ℝ) (QuadraticReport.vHi i k l:ℝ))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103402/10^6 := by
  apply reuse464_derivative _ hp ht v hv q
  intro i hi
  let j : Fin 208 := ⟨i.val-48,by have := i.isLt; omega⟩
  have idx : remainingIndex (by decide) j=i := Fin.ext (by change 48+(i.val-48)=i.val; omega)
  simpa only [idx] using hd j

#print axioms center_after_reuse
#print axioms derivative_after_reuse
end HopfSpec.PhysicalMatching
