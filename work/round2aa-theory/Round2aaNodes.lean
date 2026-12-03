import Round2zBranch

noncomputable section
namespace HopfSpec.MixedReport.Parametric
open FrozenMatching

/-- Varying both the parameter and normalized shooting coordinates. -/
def nodeDirection (i : Fin 677) : Domain →L[ℝ] ProfilePoint :=
  (ContinuousLinearMap.pi (fun k : Fin 4 => (nodeWeight i : ℝ) •
    (ContinuousLinearMap.proj (nodeRow i k) : RowArray →L[ℝ] ℝ))).comp
    (ContinuousLinearMap.snd ℝ ℝ RowArray)

theorem nodeDirection_apply (i : Fin 677) (d : Domain) :
    nodeDirection i d = displacement d.2 i := rfl

theorem node_strict (i : Fin 677) (p : Domain) :
    HasStrictFDerivAt (fun w : Domain => nodes w.2 i) (nodeDirection i) p := by
  exact (nodeDirection i).hasStrictFDerivAt.const_add (TransitionMatching.archivedCenters i)

def pairDirection (i : Fin 677) : Domain →L[ℝ] ℝ × ProfilePoint :=
  (ContinuousLinearMap.fst ℝ ℝ RowArray).prod (nodeDirection i)

theorem node_pair_strict (i : Fin 677) (p : Domain) :
    HasStrictFDerivAt (fun w : Domain => (w.1, nodes w.2 i)) (pairDirection i) p :=
  (ContinuousLinearMap.fst ℝ ℝ RowArray).hasStrictFDerivAt.prodMk (node_strict i p)

/-- Only the last endpoint is translated. Its fixed shift has zero differential. -/
theorem recentered_strict (H : ℝ → SegmentEndpoints) (i : Fin 676)
    {p : ℝ × ProfilePoint} {L : (ℝ × ProfilePoint) →L[ℝ] ProfilePoint}
    (D : HasStrictFDerivAt (fun w : ℝ × ProfilePoint => H w.1 i w.2) L p) :
    HasStrictFDerivAt (fun w : ℝ × ProfilePoint => recenteredEndpoints (H w.1) i w.2) L p := by
  by_cases hi : i=675
  · simpa only [recenteredEndpoints,if_pos hi] using D.sub_const terminalShift
  · simpa only [recenteredEndpoints,if_neg hi] using D

theorem recentered_node_strict (H : ℝ → SegmentEndpoints) (i : Fin 676) (p : Domain)
    {L : (ℝ × ProfilePoint) →L[ℝ] ProfilePoint}
    (D : HasStrictFDerivAt (fun w : ℝ × ProfilePoint => H w.1 i w.2) L (p.1,nodes p.2 i.castSucc)) :
    HasStrictFDerivAt (fun w : Domain => recenteredEndpoints (H w.1) i (nodes w.2 i.castSucc))
      (L.comp (pairDirection i.castSucc)) p :=
  (recentered_strict H i D).comp p (node_pair_strict i.castSucc p)

theorem jump_node_strict (H : ℝ → SegmentEndpoints) (i : Fin 676) (p : Domain)
    {L : (ℝ × ProfilePoint) →L[ℝ] ProfilePoint}
    (D : HasStrictFDerivAt (fun w : ℝ × ProfilePoint => H w.1 i w.2) L (p.1,nodes p.2 i.castSucc)) :
    HasStrictFDerivAt (fun w : Domain => recenteredEndpoints (H w.1) i (nodes w.2 i.castSucc) -
        nodes w.2 i.succ) (L.comp (pairDirection i.castSucc) - nodeDirection i.succ) p :=
  (recentered_node_strict H i p D).sub (node_strict i.succ p)

#print axioms nodeDirection_apply
#print axioms node_strict
#print axioms node_pair_strict
#print axioms recentered_strict
#print axioms recentered_node_strict
#print axioms jump_node_strict
end HopfSpec.MixedReport.Parametric
