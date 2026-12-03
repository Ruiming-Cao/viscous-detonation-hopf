import Round2uBatch0525P0
import Round2uBatch0525P1
import Round2uBatch0525P2
import Round2uBatch0525P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0525S0N1536 : Budget r0525Packed 525 r0525Den 0 1536 1879 := @join r0525Packed 525 r0525Den 0 768 768 461 1418 r0525Part0 r0525Part1
private theorem r0525S1536N1172 : Budget r0525Packed 525 r0525Den 1536 1172 1277 := @join r0525Packed 525 r0525Den 1536 768 404 1252 25 r0525Part2 r0525Part3
private theorem r0525S0N2708 : Budget r0525Packed 525 r0525Den 0 2708 3156 := @join r0525Packed 525 r0525Den 0 1536 1172 1879 1277 r0525S0N1536 r0525S1536N1172
theorem r0525 : (∑ j : Row, |coeff 525 j|) ≤ 8/10^11 :=
  close_row 525 (p:=r0525Packed) (d:=r0525Den) (b:=3156) r0525Bits r0525Scale (by decide) r0525S0N2708
#print axioms r0525
end HopfSpec.MixedReport.FrozenRows.RowBatch
