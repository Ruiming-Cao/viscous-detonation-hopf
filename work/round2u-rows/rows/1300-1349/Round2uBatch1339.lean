import Round2uBatch1339P0
import Round2uBatch1339P1
import Round2uBatch1339P2
import Round2uBatch1339P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1339S0N1536 : Budget r1339Packed 1339 r1339Den 0 1536 339 := @join r1339Packed 1339 r1339Den 0 768 768 48 291 r1339Part0 r1339Part1
private theorem r1339S1536N1172 : Budget r1339Packed 1339 r1339Den 1536 1172 812 := @join r1339Packed 1339 r1339Den 1536 768 404 787 25 r1339Part2 r1339Part3
private theorem r1339S0N2708 : Budget r1339Packed 1339 r1339Den 0 2708 1151 := @join r1339Packed 1339 r1339Den 0 1536 1172 339 812 r1339S0N1536 r1339S1536N1172
theorem r1339 : (∑ j : Row, |coeff 1339 j|) ≤ 8/10^11 :=
  close_row 1339 (p:=r1339Packed) (d:=r1339Den) (b:=1151) r1339Bits r1339Scale (by decide) r1339S0N2708
#print axioms r1339
end HopfSpec.MixedReport.FrozenRows.RowBatch
