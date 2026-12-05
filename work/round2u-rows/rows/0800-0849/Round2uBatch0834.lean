import Round2uBatch0834P0
import Round2uBatch0834P1
import Round2uBatch0834P2
import Round2uBatch0834P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0834S0N1536 : Budget r0834Packed 834 r0834Den 0 1536 2342 := @join r0834Packed 834 r0834Den 0 768 768 48 2294 r0834Part0 r0834Part1
private theorem r0834S1536N1172 : Budget r0834Packed 834 r0834Den 1536 1172 2388 := @join r0834Packed 834 r0834Den 1536 768 404 2362 26 r0834Part2 r0834Part3
private theorem r0834S0N2708 : Budget r0834Packed 834 r0834Den 0 2708 4730 := @join r0834Packed 834 r0834Den 0 1536 1172 2342 2388 r0834S0N1536 r0834S1536N1172
theorem r0834 : (∑ j : Row, |coeff 834 j|) ≤ 8/10^11 :=
  close_row 834 (p:=r0834Packed) (d:=r0834Den) (b:=4730) r0834Bits r0834Scale (by decide) r0834S0N2708
#print axioms r0834
end HopfSpec.MixedReport.FrozenRows.RowBatch
