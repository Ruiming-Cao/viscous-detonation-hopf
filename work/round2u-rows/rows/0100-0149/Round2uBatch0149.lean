import Round2uBatch0149P0
import Round2uBatch0149P1
import Round2uBatch0149P2
import Round2uBatch0149P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0149S0N1536 : Budget r0149Packed 149 r0149Den 0 1536 2342 := @join r0149Packed 149 r0149Den 0 768 768 1044 1298 r0149Part0 r0149Part1
private theorem r0149S1536N1172 : Budget r0149Packed 149 r0149Den 1536 1172 1412 := @join r0149Packed 149 r0149Den 1536 768 404 1387 25 r0149Part2 r0149Part3
private theorem r0149S0N2708 : Budget r0149Packed 149 r0149Den 0 2708 3754 := @join r0149Packed 149 r0149Den 0 1536 1172 2342 1412 r0149S0N1536 r0149S1536N1172
theorem r0149 : (∑ j : Row, |coeff 149 j|) ≤ 8/10^11 :=
  close_row 149 (p:=r0149Packed) (d:=r0149Den) (b:=3754) r0149Bits r0149Scale (by decide) r0149S0N2708
#print axioms r0149
end HopfSpec.MixedReport.FrozenRows.RowBatch
