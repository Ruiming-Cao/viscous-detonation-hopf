import Round2uBatch0975P0
import Round2uBatch0975P1
import Round2uBatch0975P2
import Round2uBatch0975P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0975S0N1536 : Budget r0975Packed 975 r0975Den 0 1536 692 := @join r0975Packed 975 r0975Den 0 768 768 48 644 r0975Part0 r0975Part1
private theorem r0975S1536N1172 : Budget r0975Packed 975 r0975Den 1536 1172 783 := @join r0975Packed 975 r0975Den 1536 768 404 758 25 r0975Part2 r0975Part3
private theorem r0975S0N2708 : Budget r0975Packed 975 r0975Den 0 2708 1475 := @join r0975Packed 975 r0975Den 0 1536 1172 692 783 r0975S0N1536 r0975S1536N1172
theorem r0975 : (∑ j : Row, |coeff 975 j|) ≤ 8/10^11 :=
  close_row 975 (p:=r0975Packed) (d:=r0975Den) (b:=1475) r0975Bits r0975Scale (by decide) r0975S0N2708
#print axioms r0975
end HopfSpec.MixedReport.FrozenRows.RowBatch
