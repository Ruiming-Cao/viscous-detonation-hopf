import Round2uBatch0284P0
import Round2uBatch0284P1
import Round2uBatch0284P2
import Round2uBatch0284P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0284S0N1536 : Budget r0284Packed 284 r0284Den 0 1536 916 := @join r0284Packed 284 r0284Den 0 768 768 369 547 r0284Part0 r0284Part1
private theorem r0284S1536N1172 : Budget r0284Packed 284 r0284Den 1536 1172 623 := @join r0284Packed 284 r0284Den 1536 768 404 598 25 r0284Part2 r0284Part3
private theorem r0284S0N2708 : Budget r0284Packed 284 r0284Den 0 2708 1539 := @join r0284Packed 284 r0284Den 0 1536 1172 916 623 r0284S0N1536 r0284S1536N1172
theorem r0284 : (∑ j : Row, |coeff 284 j|) ≤ 8/10^11 :=
  close_row 284 (p:=r0284Packed) (d:=r0284Den) (b:=1539) r0284Bits r0284Scale (by decide) r0284S0N2708
#print axioms r0284
end HopfSpec.MixedReport.FrozenRows.RowBatch
