import Round2uBatch0529P0
import Round2uBatch0529P1
import Round2uBatch0529P2
import Round2uBatch0529P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0529S0N1536 : Budget r0529Packed 529 r0529Den 0 1536 1764 := @join r0529Packed 529 r0529Den 0 768 768 454 1310 r0529Part0 r0529Part1
private theorem r0529S1536N1172 : Budget r0529Packed 529 r0529Den 1536 1172 1407 := @join r0529Packed 529 r0529Den 1536 768 404 1382 25 r0529Part2 r0529Part3
private theorem r0529S0N2708 : Budget r0529Packed 529 r0529Den 0 2708 3171 := @join r0529Packed 529 r0529Den 0 1536 1172 1764 1407 r0529S0N1536 r0529S1536N1172
theorem r0529 : (∑ j : Row, |coeff 529 j|) ≤ 8/10^11 :=
  close_row 529 (p:=r0529Packed) (d:=r0529Den) (b:=3171) r0529Bits r0529Scale (by decide) r0529S0N2708
#print axioms r0529
end HopfSpec.MixedReport.FrozenRows.RowBatch
