import Round2iMixedCaps
import Round2iScaledTail
import Round2iLinearError

noncomputable section
open Set
namespace HopfSpec.MixedReport
open FrozenMatching LeftArc.WeightedBatch PhysicalMatching

def centerAt (i : Fin 256) : Prop := ∀ k,
  tailJumps endpoint TransitionMatching.archivedCenters i k ∈
    Icc (central i k false:ℝ) (central i k true:ℝ)
def derivativeAt (i : Fin 256) : Prop := ∀ x, wholeBox i x → ∀ k j,
  matrixError (fderiv ℝ endpoint x) i k j ∈ Icc (tangent i k j false:ℝ) (tangent i k j true:ℝ)

private theorem with_last {P : Fin 256 → Prop}
    (early : ∀ t : Fin 207, P (remainingIndex (by decide) t))
    (last : P 255) (i : Fin 256) (hi : 48 ≤ i.val) : P i := by
  by_cases lt : i.val<255
  · let t : Fin 207 := ⟨i.val-48,by omega⟩
    have idx : remainingIndex (by decide) t=i := Fin.ext (by change 48+(i.val-48)=i.val; omega)
    exact idx ▸ early t
  · have idx : i=255 := Fin.ext (by change i.val=255; omega)
    exact idx ▸ last

theorem mixed_center (early : ∀ j : Fin 207, centerAt (remainingIndex (by decide) j)) (q : Row) :
    |prefixJumps endpoint TransitionMatching.archivedCenters q|/(rowWeight q:ℝ)≤432078/10^6 := by
  have last : centerAt 255 := by
    intro k
    simpa only [(terminal_same.1 k).1,(terminal_same.1 k).2] using
      (show tailJumps endpoint TransitionMatching.archivedCenters 255 k ∈
        Icc (QuadraticReport.cLo 255 k:ℝ) (QuadraticReport.cHi 255 k:ℝ) from last_center_certified k)
  have hc : centerCaps208 (centerFactor:ℝ) := by
    intro i hi k
    exact center_cap_of_enclosure (with_last early last i hi k) ⟨(fits_all i k).1,(fits_all i k).2.1⟩
  exact (scaled208_center (by norm_num [centerFactor]) hc q).trans_eq (by norm_num [centerFactor])

theorem mixed_derivative_of_terminal_report (last : ∀ x, wholeBox 255 x → reportAt 255 x)
    (early : ∀ j : Fin 207, derivativeAt (remainingIndex (by decide) j))
    {p : NodeArray} (hp : oldBoxes p) (ht : tailBoxes p)
    (v : NodeArray) (hv : unitDirections v) (q : Row) :
    |fderiv ℝ (prefixJumps endpoint) p v q-prefixTrial v q|/(rowWeight q:ℝ)≤103422/10^6 := by
  have endReport : derivativeAt 255 := by
    intro x hx k j
    simpa only [(terminal_same.2 k j).1,(terminal_same.2 k j).2] using
      (show matrixError (fderiv ℝ endpoint x) 255 k j ∈
        Icc (QuadraticReport.vLo 255 k j:ℝ) (QuadraticReport.vHi 255 k j:ℝ) from last x hx k j)
  have hd : derivativeCaps208 (derivativeFactor:ℝ) := by
    intro i hi x hx k
    exact derivative_cap_of_enclosure (with_last early endReport i hi x hx k) (fits_all i k).2.2
  exact (scaled208_derivative (by norm_num [derivativeFactor]) hd hp ht v hv q).trans_eq (by norm_num [derivativeFactor])

#print axioms mixed_center
#print axioms mixed_derivative_of_terminal_report
end HopfSpec.MixedReport
