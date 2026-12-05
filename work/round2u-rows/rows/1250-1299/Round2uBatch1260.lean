import Round2uBatch1260P0
import Round2uBatch1260P1
import Round2uBatch1260P2
import Round2uBatch1260P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1260S0N1536 : Budget r1260Packed 1260 r1260Den 0 1536 306 := @join r1260Packed 1260 r1260Den 0 768 768 48 258 r1260Part0 r1260Part1
private theorem r1260S1536N1172 : Budget r1260Packed 1260 r1260Den 1536 1172 597 := @join r1260Packed 1260 r1260Den 1536 768 404 572 25 r1260Part2 r1260Part3
private theorem r1260S0N2708 : Budget r1260Packed 1260 r1260Den 0 2708 903 := @join r1260Packed 1260 r1260Den 0 1536 1172 306 597 r1260S0N1536 r1260S1536N1172
theorem r1260 : (∑ j : Row, |coeff 1260 j|) ≤ 8/10^11 :=
  close_row 1260 (p:=r1260Packed) (d:=r1260Den) (b:=903) r1260Bits r1260Scale (by decide) r1260S0N2708
#print axioms r1260
end HopfSpec.MixedReport.FrozenRows.RowBatch
