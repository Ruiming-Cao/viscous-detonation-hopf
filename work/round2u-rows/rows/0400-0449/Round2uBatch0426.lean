import Round2uBatch0426P0
import Round2uBatch0426P1
import Round2uBatch0426P2
import Round2uBatch0426P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0426S0N1536 : Budget r0426Packed 426 r0426Den 0 1536 3440 := @join r0426Packed 426 r0426Den 0 768 768 1078 2362 r0426Part0 r0426Part1
private theorem r0426S1536N1172 : Budget r0426Packed 426 r0426Den 1536 1172 2337 := @join r0426Packed 426 r0426Den 1536 768 404 2311 26 r0426Part2 r0426Part3
private theorem r0426S0N2708 : Budget r0426Packed 426 r0426Den 0 2708 5777 := @join r0426Packed 426 r0426Den 0 1536 1172 3440 2337 r0426S0N1536 r0426S1536N1172
theorem r0426 : (∑ j : Row, |coeff 426 j|) ≤ 8/10^11 :=
  close_row 426 (p:=r0426Packed) (d:=r0426Den) (b:=5777) r0426Bits r0426Scale (by decide) r0426S0N2708
#print axioms r0426
end HopfSpec.MixedReport.FrozenRows.RowBatch
