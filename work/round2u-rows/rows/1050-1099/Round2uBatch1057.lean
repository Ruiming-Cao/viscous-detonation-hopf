import Round2uBatch1057P0
import Round2uBatch1057P1
import Round2uBatch1057P2
import Round2uBatch1057P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1057S0N1536 : Budget r1057Packed 1057 r1057Den 0 1536 977 := @join r1057Packed 1057 r1057Den 0 768 768 48 929 r1057Part0 r1057Part1
private theorem r1057S1536N1172 : Budget r1057Packed 1057 r1057Den 1536 1172 1349 := @join r1057Packed 1057 r1057Den 1536 768 404 1324 25 r1057Part2 r1057Part3
private theorem r1057S0N2708 : Budget r1057Packed 1057 r1057Den 0 2708 2326 := @join r1057Packed 1057 r1057Den 0 1536 1172 977 1349 r1057S0N1536 r1057S1536N1172
theorem r1057 : (∑ j : Row, |coeff 1057 j|) ≤ 8/10^11 :=
  close_row 1057 (p:=r1057Packed) (d:=r1057Den) (b:=2326) r1057Bits r1057Scale (by decide) r1057S0N2708
#print axioms r1057
end HopfSpec.MixedReport.FrozenRows.RowBatch
