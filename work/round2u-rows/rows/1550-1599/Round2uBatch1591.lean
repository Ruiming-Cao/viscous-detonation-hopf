import Round2uBatch1591P0
import Round2uBatch1591P1
import Round2uBatch1591P2
import Round2uBatch1591P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1591S0N1536 : Budget r1591Packed 1591 r1591Den 0 1536 96 := @join r1591Packed 1591 r1591Den 0 768 768 48 48 r1591Part0 r1591Part1
private theorem r1591S1536N1172 : Budget r1591Packed 1591 r1591Den 1536 1172 776 := @join r1591Packed 1591 r1591Den 1536 768 404 751 25 r1591Part2 r1591Part3
private theorem r1591S0N2708 : Budget r1591Packed 1591 r1591Den 0 2708 872 := @join r1591Packed 1591 r1591Den 0 1536 1172 96 776 r1591S0N1536 r1591S1536N1172
theorem r1591 : (∑ j : Row, |coeff 1591 j|) ≤ 8/10^11 :=
  close_row 1591 (p:=r1591Packed) (d:=r1591Den) (b:=872) r1591Bits r1591Scale (by decide) r1591S0N2708
#print axioms r1591
end HopfSpec.MixedReport.FrozenRows.RowBatch
