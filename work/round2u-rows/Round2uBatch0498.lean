import Round2uBatch0498P0
import Round2uBatch0498P1
import Round2uBatch0498P2
import Round2uBatch0498P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0498S0N1536 : Budget r0498Packed 498 r0498Den 0 1536 3157 := @join r0498Packed 498 r0498Den 0 768 768 869 2288 r0498Part0 r0498Part1
private theorem r0498S1536N1172 : Budget r0498Packed 498 r0498Den 1536 1172 2430 := @join r0498Packed 498 r0498Den 1536 768 404 2405 25 r0498Part2 r0498Part3
private theorem r0498S0N2708 : Budget r0498Packed 498 r0498Den 0 2708 5587 := @join r0498Packed 498 r0498Den 0 1536 1172 3157 2430 r0498S0N1536 r0498S1536N1172
theorem r0498 : (∑ j : Row, |coeff 498 j|) ≤ 8/10^11 :=
  close_row 498 (p:=r0498Packed) (d:=r0498Den) (b:=5587) r0498Bits r0498Scale (by decide) r0498S0N2708
#print axioms r0498
end HopfSpec.MixedReport.FrozenRows.RowBatch
