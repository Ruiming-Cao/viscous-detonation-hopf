import Round2uBatch1117P0
import Round2uBatch1117P1
import Round2uBatch1117P2
import Round2uBatch1117P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1117S0N1536 : Budget r1117Packed 1117 r1117Den 0 1536 926 := @join r1117Packed 1117 r1117Den 0 768 768 48 878 r1117Part0 r1117Part1
private theorem r1117S1536N1172 : Budget r1117Packed 1117 r1117Den 1536 1172 1376 := @join r1117Packed 1117 r1117Den 1536 768 404 1351 25 r1117Part2 r1117Part3
private theorem r1117S0N2708 : Budget r1117Packed 1117 r1117Den 0 2708 2302 := @join r1117Packed 1117 r1117Den 0 1536 1172 926 1376 r1117S0N1536 r1117S1536N1172
theorem r1117 : (∑ j : Row, |coeff 1117 j|) ≤ 8/10^11 :=
  close_row 1117 (p:=r1117Packed) (d:=r1117Den) (b:=2302) r1117Bits r1117Scale (by decide) r1117S0N2708
#print axioms r1117
end HopfSpec.MixedReport.FrozenRows.RowBatch
