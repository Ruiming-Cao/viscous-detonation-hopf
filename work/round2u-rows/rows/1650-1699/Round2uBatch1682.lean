import Round2uBatch1682P0
import Round2uBatch1682P1
import Round2uBatch1682P2
import Round2uBatch1682P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1682S0N1536 : Budget r1682Packed 1682 r1682Den 0 1536 96 := @join r1682Packed 1682 r1682Den 0 768 768 48 48 r1682Part0 r1682Part1
private theorem r1682S1536N1172 : Budget r1682Packed 1682 r1682Den 1536 1172 2019 := @join r1682Packed 1682 r1682Den 1536 768 404 1994 25 r1682Part2 r1682Part3
private theorem r1682S0N2708 : Budget r1682Packed 1682 r1682Den 0 2708 2115 := @join r1682Packed 1682 r1682Den 0 1536 1172 96 2019 r1682S0N1536 r1682S1536N1172
theorem r1682 : (∑ j : Row, |coeff 1682 j|) ≤ 8/10^11 :=
  close_row 1682 (p:=r1682Packed) (d:=r1682Den) (b:=2115) r1682Bits r1682Scale (by decide) r1682S0N2708
#print axioms r1682
end HopfSpec.MixedReport.FrozenRows.RowBatch
