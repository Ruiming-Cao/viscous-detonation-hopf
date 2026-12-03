import Round2uBatch0453P0
import Round2uBatch0453P1
import Round2uBatch0453P2
import Round2uBatch0453P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0453S0N1536 : Budget r0453Packed 453 r0453Den 0 1536 1892 := @join r0453Packed 453 r0453Den 0 768 768 573 1319 r0453Part0 r0453Part1
private theorem r0453S1536N1172 : Budget r0453Packed 453 r0453Den 1536 1172 1338 := @join r0453Packed 453 r0453Den 1536 768 404 1313 25 r0453Part2 r0453Part3
private theorem r0453S0N2708 : Budget r0453Packed 453 r0453Den 0 2708 3230 := @join r0453Packed 453 r0453Den 0 1536 1172 1892 1338 r0453S0N1536 r0453S1536N1172
theorem r0453 : (∑ j : Row, |coeff 453 j|) ≤ 8/10^11 :=
  close_row 453 (p:=r0453Packed) (d:=r0453Den) (b:=3230) r0453Bits r0453Scale (by decide) r0453S0N2708
#print axioms r0453
end HopfSpec.MixedReport.FrozenRows.RowBatch
