import Round2uBatch0629P0
import Round2uBatch0629P1
import Round2uBatch0629P2
import Round2uBatch0629P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0629S0N1536 : Budget r0629Packed 629 r0629Den 0 1536 1735 := @join r0629Packed 629 r0629Den 0 768 768 294 1441 r0629Part0 r0629Part1
private theorem r0629S1536N1172 : Budget r0629Packed 629 r0629Den 1536 1172 1387 := @join r0629Packed 629 r0629Den 1536 768 404 1362 25 r0629Part2 r0629Part3
private theorem r0629S0N2708 : Budget r0629Packed 629 r0629Den 0 2708 3122 := @join r0629Packed 629 r0629Den 0 1536 1172 1735 1387 r0629S0N1536 r0629S1536N1172
theorem r0629 : (∑ j : Row, |coeff 629 j|) ≤ 8/10^11 :=
  close_row 629 (p:=r0629Packed) (d:=r0629Den) (b:=3122) r0629Bits r0629Scale (by decide) r0629S0N2708
#print axioms r0629
end HopfSpec.MixedReport.FrozenRows.RowBatch
