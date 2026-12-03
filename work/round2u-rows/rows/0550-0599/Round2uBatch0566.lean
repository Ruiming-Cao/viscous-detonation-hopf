import Round2uBatch0566P0
import Round2uBatch0566P1
import Round2uBatch0566P2
import Round2uBatch0566P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0566S0N1536 : Budget r0566Packed 566 r0566Den 0 1536 3203 := @join r0566Packed 566 r0566Den 0 768 768 655 2548 r0566Part0 r0566Part1
private theorem r0566S1536N1172 : Budget r0566Packed 566 r0566Den 1536 1172 2263 := @join r0566Packed 566 r0566Den 1536 768 404 2237 26 r0566Part2 r0566Part3
private theorem r0566S0N2708 : Budget r0566Packed 566 r0566Den 0 2708 5466 := @join r0566Packed 566 r0566Den 0 1536 1172 3203 2263 r0566S0N1536 r0566S1536N1172
theorem r0566 : (∑ j : Row, |coeff 566 j|) ≤ 8/10^11 :=
  close_row 566 (p:=r0566Packed) (d:=r0566Den) (b:=5466) r0566Bits r0566Scale (by decide) r0566S0N2708
#print axioms r0566
end HopfSpec.MixedReport.FrozenRows.RowBatch
