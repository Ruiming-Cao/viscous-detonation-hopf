import Round2uBatch1557P0
import Round2uBatch1557P1
import Round2uBatch1557P2
import Round2uBatch1557P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1557S0N1536 : Budget r1557Packed 1557 r1557Den 0 1536 96 := @join r1557Packed 1557 r1557Den 0 768 768 48 48 r1557Part0 r1557Part1
private theorem r1557S1536N1172 : Budget r1557Packed 1557 r1557Den 1536 1172 1300 := @join r1557Packed 1557 r1557Den 1536 768 404 1275 25 r1557Part2 r1557Part3
private theorem r1557S0N2708 : Budget r1557Packed 1557 r1557Den 0 2708 1396 := @join r1557Packed 1557 r1557Den 0 1536 1172 96 1300 r1557S0N1536 r1557S1536N1172
theorem r1557 : (∑ j : Row, |coeff 1557 j|) ≤ 8/10^11 :=
  close_row 1557 (p:=r1557Packed) (d:=r1557Den) (b:=1396) r1557Bits r1557Scale (by decide) r1557S0N2708
#print axioms r1557
end HopfSpec.MixedReport.FrozenRows.RowBatch
