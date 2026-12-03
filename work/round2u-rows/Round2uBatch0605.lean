import Round2uBatch0605P0
import Round2uBatch0605P1
import Round2uBatch0605P2
import Round2uBatch0605P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0605S0N1536 : Budget r0605Packed 605 r0605Den 0 1536 1700 := @join r0605Packed 605 r0605Den 0 768 768 337 1363 r0605Part0 r0605Part1
private theorem r0605S1536N1172 : Budget r0605Packed 605 r0605Den 1536 1172 1370 := @join r0605Packed 605 r0605Den 1536 768 404 1345 25 r0605Part2 r0605Part3
private theorem r0605S0N2708 : Budget r0605Packed 605 r0605Den 0 2708 3070 := @join r0605Packed 605 r0605Den 0 1536 1172 1700 1370 r0605S0N1536 r0605S1536N1172
theorem r0605 : (∑ j : Row, |coeff 605 j|) ≤ 8/10^11 :=
  close_row 605 (p:=r0605Packed) (d:=r0605Den) (b:=3070) r0605Bits r0605Scale (by decide) r0605S0N2708
#print axioms r0605
end HopfSpec.MixedReport.FrozenRows.RowBatch
