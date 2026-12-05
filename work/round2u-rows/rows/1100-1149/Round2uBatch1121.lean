import Round2uBatch1121P0
import Round2uBatch1121P1
import Round2uBatch1121P2
import Round2uBatch1121P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1121S0N1536 : Budget r1121Packed 1121 r1121Den 0 1536 850 := @join r1121Packed 1121 r1121Den 0 768 768 48 802 r1121Part0 r1121Part1
private theorem r1121S1536N1172 : Budget r1121Packed 1121 r1121Den 1536 1172 1468 := @join r1121Packed 1121 r1121Den 1536 768 404 1443 25 r1121Part2 r1121Part3
private theorem r1121S0N2708 : Budget r1121Packed 1121 r1121Den 0 2708 2318 := @join r1121Packed 1121 r1121Den 0 1536 1172 850 1468 r1121S0N1536 r1121S1536N1172
theorem r1121 : (∑ j : Row, |coeff 1121 j|) ≤ 8/10^11 :=
  close_row 1121 (p:=r1121Packed) (d:=r1121Den) (b:=2318) r1121Bits r1121Scale (by decide) r1121S0N2708
#print axioms r1121
end HopfSpec.MixedReport.FrozenRows.RowBatch
