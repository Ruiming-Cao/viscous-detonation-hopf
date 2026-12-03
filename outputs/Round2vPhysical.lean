import Round2vColdEntries
import Round2vArcPhysical
import Round2vThreshold
noncomputable section
open Set Metric
namespace HopfSpec.MixedReport.FourGain
open LeftArc.WeightedBatch VolumeFlow.Cold
/-- The two cold endpoint derivatives have already been enclosed on their entire boxes. -/
theorem orbit_from_first_two_jacobians
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠2706 → (∑ j : Row, |FrozenRows.coeff q j|)≤8/10^11)
    (first : ∀ z∈closedBall (0:RowArray) 1, ∀ k l, |entryError z 0 k l| ≤ 5/10^4)
    (second : ∀ z∈closedBall (0:RowArray) 1, ∀ k l, |entryError z 1 k l| ≤ 8/10^5) :
    HasMatchedOrbit := by
  apply orbit_of_arc_tolerances reports rows
  intro z hz j k l
  fin_cases j
  · exact (first z hz k l).trans (by norm_num [arcTol])
  · exact (second z hz k l).trans (by norm_num [arcTol])
  · exact (closed_entries z hz 0 k l).trans (by norm_num [arcTol])
  · exact (closed_entries z hz 1 k l).trans (by norm_num [arcTol])
#print axioms orbit_from_first_two_jacobians

theorem orbit_from_first_and_threshold_lip
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠2706 → (∑ j : Row, |FrozenRows.coeff q j|)≤8/10^11)
    (first : ∀ z∈closedBall (0:RowArray) 1, ∀ k l, |entryError z 0 k l| ≤ 5/10^4)
    (lip : ∀ l, VolumeFlow.ThresholdAxisLip l) : HasMatchedOrbit := by
  apply orbit_from_first_two_jacobians reports rows first
  intro z hz k l
  exact VolumeFlow.threshold_entries_of_lip z hz k l (lip l)

#print axioms orbit_from_first_and_threshold_lip
end HopfSpec.MixedReport.FourGain
