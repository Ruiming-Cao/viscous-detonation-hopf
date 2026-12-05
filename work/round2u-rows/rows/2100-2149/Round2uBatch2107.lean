import Round2uBatch2107P0
import Round2uBatch2107P1
import Round2uBatch2107P2
import Round2uBatch2107P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2107S0N1536 : Budget r2107Packed 2107 r2107Den 0 1536 96 := @join r2107Packed 2107 r2107Den 0 768 768 48 48 r2107Part0 r2107Part1
private theorem r2107S1536N1172 : Budget r2107Packed 2107 r2107Den 1536 1172 218 := @join r2107Packed 2107 r2107Den 1536 768 404 193 25 r2107Part2 r2107Part3
private theorem r2107S0N2708 : Budget r2107Packed 2107 r2107Den 0 2708 314 := @join r2107Packed 2107 r2107Den 0 1536 1172 96 218 r2107S0N1536 r2107S1536N1172
theorem r2107 : (∑ j : Row, |coeff 2107 j|) ≤ 8/10^11 :=
  close_row 2107 (p:=r2107Packed) (d:=r2107Den) (b:=314) r2107Bits r2107Scale (by decide) r2107S0N2708
#print axioms r2107
end HopfSpec.MixedReport.FrozenRows.RowBatch
