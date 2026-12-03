import Round2uBatch0734P0
import Round2uBatch0734P1
import Round2uBatch0734P2
import Round2uBatch0734P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0734S0N1536 : Budget r0734Packed 734 r0734Den 0 1536 2567 := @join r0734Packed 734 r0734Den 0 768 768 201 2366 r0734Part0 r0734Part1
private theorem r0734S1536N1172 : Budget r0734Packed 734 r0734Den 1536 1172 2187 := @join r0734Packed 734 r0734Den 1536 768 404 2162 25 r0734Part2 r0734Part3
private theorem r0734S0N2708 : Budget r0734Packed 734 r0734Den 0 2708 4754 := @join r0734Packed 734 r0734Den 0 1536 1172 2567 2187 r0734S0N1536 r0734S1536N1172
theorem r0734 : (∑ j : Row, |coeff 734 j|) ≤ 8/10^11 :=
  close_row 734 (p:=r0734Packed) (d:=r0734Den) (b:=4754) r0734Bits r0734Scale (by decide) r0734S0N2708
#print axioms r0734
end HopfSpec.MixedReport.FrozenRows.RowBatch
