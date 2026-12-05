import Round2uBatch1932P0
import Round2uBatch1932P1
import Round2uBatch1932P2
import Round2uBatch1932P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1932S0N1536 : Budget r1932Packed 1932 r1932Den 0 1536 96 := @join r1932Packed 1932 r1932Den 0 768 768 48 48 r1932Part0 r1932Part1
private theorem r1932S1536N1172 : Budget r1932Packed 1932 r1932Den 1536 1172 298 := @join r1932Packed 1932 r1932Den 1536 768 404 273 25 r1932Part2 r1932Part3
private theorem r1932S0N2708 : Budget r1932Packed 1932 r1932Den 0 2708 394 := @join r1932Packed 1932 r1932Den 0 1536 1172 96 298 r1932S0N1536 r1932S1536N1172
theorem r1932 : (∑ j : Row, |coeff 1932 j|) ≤ 8/10^11 :=
  close_row 1932 (p:=r1932Packed) (d:=r1932Den) (b:=394) r1932Bits r1932Scale (by decide) r1932S0N2708
#print axioms r1932
end HopfSpec.MixedReport.FrozenRows.RowBatch
