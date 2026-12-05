import Round2uBatch1107P0
import Round2uBatch1107P1
import Round2uBatch1107P2
import Round2uBatch1107P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1107S0N1536 : Budget r1107Packed 1107 r1107Den 0 1536 517 := @join r1107Packed 1107 r1107Den 0 768 768 48 469 r1107Part0 r1107Part1
private theorem r1107S1536N1172 : Budget r1107Packed 1107 r1107Den 1536 1172 798 := @join r1107Packed 1107 r1107Den 1536 768 404 773 25 r1107Part2 r1107Part3
private theorem r1107S0N2708 : Budget r1107Packed 1107 r1107Den 0 2708 1315 := @join r1107Packed 1107 r1107Den 0 1536 1172 517 798 r1107S0N1536 r1107S1536N1172
theorem r1107 : (∑ j : Row, |coeff 1107 j|) ≤ 8/10^11 :=
  close_row 1107 (p:=r1107Packed) (d:=r1107Den) (b:=1315) r1107Bits r1107Scale (by decide) r1107S0N2708
#print axioms r1107
end HopfSpec.MixedReport.FrozenRows.RowBatch
