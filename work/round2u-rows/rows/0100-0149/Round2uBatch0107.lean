import Round2uBatch0107P0
import Round2uBatch0107P1
import Round2uBatch0107P2
import Round2uBatch0107P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0107S0N1536 : Budget r0107Packed 107 r0107Den 0 1536 1421 := @join r0107Packed 107 r0107Den 0 768 768 670 751 r0107Part0 r0107Part1
private theorem r0107S1536N1172 : Budget r0107Packed 107 r0107Den 1536 1172 774 := @join r0107Packed 107 r0107Den 1536 768 404 749 25 r0107Part2 r0107Part3
private theorem r0107S0N2708 : Budget r0107Packed 107 r0107Den 0 2708 2195 := @join r0107Packed 107 r0107Den 0 1536 1172 1421 774 r0107S0N1536 r0107S1536N1172
theorem r0107 : (∑ j : Row, |coeff 107 j|) ≤ 8/10^11 :=
  close_row 107 (p:=r0107Packed) (d:=r0107Den) (b:=2195) r0107Bits r0107Scale (by decide) r0107S0N2708
#print axioms r0107
end HopfSpec.MixedReport.FrozenRows.RowBatch
