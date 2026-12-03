import Round2uBatch0454P0
import Round2uBatch0454P1
import Round2uBatch0454P2
import Round2uBatch0454P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0454S0N1536 : Budget r0454Packed 454 r0454Den 0 1536 3403 := @join r0454Packed 454 r0454Den 0 768 768 1001 2402 r0454Part0 r0454Part1
private theorem r0454S1536N1172 : Budget r0454Packed 454 r0454Den 1536 1172 2242 := @join r0454Packed 454 r0454Den 1536 768 404 2217 25 r0454Part2 r0454Part3
private theorem r0454S0N2708 : Budget r0454Packed 454 r0454Den 0 2708 5645 := @join r0454Packed 454 r0454Den 0 1536 1172 3403 2242 r0454S0N1536 r0454S1536N1172
theorem r0454 : (∑ j : Row, |coeff 454 j|) ≤ 8/10^11 :=
  close_row 454 (p:=r0454Packed) (d:=r0454Den) (b:=5645) r0454Bits r0454Scale (by decide) r0454S0N2708
#print axioms r0454
end HopfSpec.MixedReport.FrozenRows.RowBatch
