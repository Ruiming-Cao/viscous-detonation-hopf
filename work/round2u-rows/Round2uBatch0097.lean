import Round2uBatch0097P0
import Round2uBatch0097P1
import Round2uBatch0097P2
import Round2uBatch0097P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0097S0N1536 : Budget r0097Packed 97 r0097Den 0 1536 2467 := @join r0097Packed 97 r0097Den 0 768 768 1118 1349 r0097Part0 r0097Part1
private theorem r0097S1536N1172 : Budget r0097Packed 97 r0097Den 1536 1172 1349 := @join r0097Packed 97 r0097Den 1536 768 404 1324 25 r0097Part2 r0097Part3
private theorem r0097S0N2708 : Budget r0097Packed 97 r0097Den 0 2708 3816 := @join r0097Packed 97 r0097Den 0 1536 1172 2467 1349 r0097S0N1536 r0097S1536N1172
theorem r0097 : (∑ j : Row, |coeff 97 j|) ≤ 8/10^11 :=
  close_row 97 (p:=r0097Packed) (d:=r0097Den) (b:=3816) r0097Bits r0097Scale (by decide) r0097S0N2708
#print axioms r0097
end HopfSpec.MixedReport.FrozenRows.RowBatch
