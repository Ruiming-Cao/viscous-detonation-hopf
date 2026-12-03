import Round2wEntries

import Round2vArcPhysical
import Round2tPhysical

noncomputable section
open Set Metric
namespace HopfSpec.MixedReport.FourGain
open LeftArc.WeightedBatch

def provedTol : Fin 4 → ℝ := ![26/10^6,25/10^6,22/10^9,22/10^9]

theorem four_jacobians_of_offsets (p : Fin 4 → Fin 16 → HotPoly.Curve) (c : ∀ l, HotPoly.FirstOffsetCertificate l (p l)) (z : RowArray) (hz : z∈closedBall 0 1) (i k l : Fin 4) :
    |entryError z i k l| ≤ provedTol i := by
  fin_cases i
  · exact first_entries_of_offsets_sharp p c z hz k l
  · exact closed_second_entries_sharp z hz k l
  · exact VolumeFlow.Cold.closed_entries z hz 0 k l
  · exact VolumeFlow.Cold.closed_entries z hz 1 k l

theorem variation_of_offsets (p : Fin 4 → Fin 16 → HotPoly.Curve) (c : ∀ l, HotPoly.FirstOffsetCertificate l (p l)) (z : RowArray) (hz : z∈closedBall 0 1) (q : Row) :
    fourAbsRow z q ≤ 67602548/10^9 := by
  have h := fourAbsRow_caps z q provedTol (by intro j; fin_cases j <;> norm_num [provedTol])
    (four_jacobians_of_offsets p c z hz)
  apply h.trans; rw [Fin.sum_univ_four]; change (30:ℝ)*(26/10^6)+348*(25/10^6)+29131*(22/10^9)+2612803*(22/10^9)≤_; norm_num

end HopfSpec.MixedReport.FourGain

