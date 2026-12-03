import Round2uBatch0068P0
import Round2uBatch0068P1
import Round2uBatch0068P2
import Round2uBatch0068P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0068S0N1536 : Budget r0068Packed 68 r0068Den 0 1536 1074 := @join r0068Packed 68 r0068Den 0 768 768 503 571 r0068Part0 r0068Part1
private theorem r0068S1536N1172 : Budget r0068Packed 68 r0068Den 1536 1172 574 := @join r0068Packed 68 r0068Den 1536 768 404 549 25 r0068Part2 r0068Part3
private theorem r0068S0N2708 : Budget r0068Packed 68 r0068Den 0 2708 1648 := @join r0068Packed 68 r0068Den 0 1536 1172 1074 574 r0068S0N1536 r0068S1536N1172
theorem r0068 : (∑ j : Row, |coeff 68 j|) ≤ 8/10^11 :=
  close_row 68 (p:=r0068Packed) (d:=r0068Den) (b:=1648) r0068Bits r0068Scale (by decide) r0068S0N2708
#print axioms r0068
end HopfSpec.MixedReport.FrozenRows.RowBatch
