import Round2uBatch0557P0
import Round2uBatch0557P1
import Round2uBatch0557P2
import Round2uBatch0557P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0557S0N1536 : Budget r0557Packed 557 r0557Den 0 1536 1756 := @join r0557Packed 557 r0557Den 0 768 768 413 1343 r0557Part0 r0557Part1
private theorem r0557S1536N1172 : Budget r0557Packed 557 r0557Den 1536 1172 1340 := @join r0557Packed 557 r0557Den 1536 768 404 1315 25 r0557Part2 r0557Part3
private theorem r0557S0N2708 : Budget r0557Packed 557 r0557Den 0 2708 3096 := @join r0557Packed 557 r0557Den 0 1536 1172 1756 1340 r0557S0N1536 r0557S1536N1172
theorem r0557 : (∑ j : Row, |coeff 557 j|) ≤ 8/10^11 :=
  close_row 557 (p:=r0557Packed) (d:=r0557Den) (b:=3096) r0557Bits r0557Scale (by decide) r0557S0N2708
#print axioms r0557
end HopfSpec.MixedReport.FrozenRows.RowBatch
