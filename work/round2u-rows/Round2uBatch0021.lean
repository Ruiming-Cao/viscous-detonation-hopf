import Round2uBatch0021P0
import Round2uBatch0021P1
import Round2uBatch0021P2
import Round2uBatch0021P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0021S0N1536 : Budget r0021Packed 21 r0021Den 0 1536 2535 := @join r0021Packed 21 r0021Den 0 768 768 1208 1327 r0021Part0 r0021Part1
private theorem r0021S1536N1172 : Budget r0021Packed 21 r0021Den 1536 1172 1466 := @join r0021Packed 21 r0021Den 1536 768 404 1441 25 r0021Part2 r0021Part3
private theorem r0021S0N2708 : Budget r0021Packed 21 r0021Den 0 2708 4001 := @join r0021Packed 21 r0021Den 0 1536 1172 2535 1466 r0021S0N1536 r0021S1536N1172
theorem r0021 : (∑ j : Row, |coeff 21 j|) ≤ 8/10^11 :=
  close_row 21 (p:=r0021Packed) (d:=r0021Den) (b:=4001) r0021Bits r0021Scale (by decide) r0021S0N2708
#print axioms r0021
end HopfSpec.MixedReport.FrozenRows.RowBatch
