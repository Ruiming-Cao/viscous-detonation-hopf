import Round2uBatch1271P0
import Round2uBatch1271P1
import Round2uBatch1271P2
import Round2uBatch1271P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1271S0N1536 : Budget r1271Packed 1271 r1271Den 0 1536 405 := @join r1271Packed 1271 r1271Den 0 768 768 48 357 r1271Part0 r1271Part1
private theorem r1271S1536N1172 : Budget r1271Packed 1271 r1271Den 1536 1172 787 := @join r1271Packed 1271 r1271Den 1536 768 404 762 25 r1271Part2 r1271Part3
private theorem r1271S0N2708 : Budget r1271Packed 1271 r1271Den 0 2708 1192 := @join r1271Packed 1271 r1271Den 0 1536 1172 405 787 r1271S0N1536 r1271S1536N1172
theorem r1271 : (∑ j : Row, |coeff 1271 j|) ≤ 8/10^11 :=
  close_row 1271 (p:=r1271Packed) (d:=r1271Den) (b:=1192) r1271Bits r1271Scale (by decide) r1271S0N2708
#print axioms r1271
end HopfSpec.MixedReport.FrozenRows.RowBatch
