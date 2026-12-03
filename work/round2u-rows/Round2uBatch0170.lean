import Round2uBatch0170P0
import Round2uBatch0170P1
import Round2uBatch0170P2
import Round2uBatch0170P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0170S0N1536 : Budget r0170Packed 170 r0170Den 0 1536 4086 := @join r0170Packed 170 r0170Den 0 768 768 1849 2237 r0170Part0 r0170Part1
private theorem r0170S1536N1172 : Budget r0170Packed 170 r0170Den 1536 1172 2288 := @join r0170Packed 170 r0170Den 1536 768 404 2262 26 r0170Part2 r0170Part3
private theorem r0170S0N2708 : Budget r0170Packed 170 r0170Den 0 2708 6374 := @join r0170Packed 170 r0170Den 0 1536 1172 4086 2288 r0170S0N1536 r0170S1536N1172
theorem r0170 : (∑ j : Row, |coeff 170 j|) ≤ 8/10^11 :=
  close_row 170 (p:=r0170Packed) (d:=r0170Den) (b:=6374) r0170Bits r0170Scale (by decide) r0170S0N2708
#print axioms r0170
end HopfSpec.MixedReport.FrozenRows.RowBatch
