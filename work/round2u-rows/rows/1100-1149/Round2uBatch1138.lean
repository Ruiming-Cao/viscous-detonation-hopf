import Round2uBatch1138P0
import Round2uBatch1138P1
import Round2uBatch1138P2
import Round2uBatch1138P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1138S0N1536 : Budget r1138Packed 1138 r1138Den 0 1536 1475 := @join r1138Packed 1138 r1138Den 0 768 768 48 1427 r1138Part0 r1138Part1
private theorem r1138S1536N1172 : Budget r1138Packed 1138 r1138Den 1536 1172 2249 := @join r1138Packed 1138 r1138Den 1536 768 404 2224 25 r1138Part2 r1138Part3
private theorem r1138S0N2708 : Budget r1138Packed 1138 r1138Den 0 2708 3724 := @join r1138Packed 1138 r1138Den 0 1536 1172 1475 2249 r1138S0N1536 r1138S1536N1172
theorem r1138 : (∑ j : Row, |coeff 1138 j|) ≤ 8/10^11 :=
  close_row 1138 (p:=r1138Packed) (d:=r1138Den) (b:=3724) r1138Bits r1138Scale (by decide) r1138S0N2708
#print axioms r1138
end HopfSpec.MixedReport.FrozenRows.RowBatch
