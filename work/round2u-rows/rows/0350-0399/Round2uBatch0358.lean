import Round2uBatch0358P0
import Round2uBatch0358P1
import Round2uBatch0358P2
import Round2uBatch0358P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0358S0N1536 : Budget r0358Packed 358 r0358Den 0 1536 3566 := @join r0358Packed 358 r0358Den 0 768 768 1256 2310 r0358Part0 r0358Part1
private theorem r0358S1536N1172 : Budget r0358Packed 358 r0358Den 1536 1172 2418 := @join r0358Packed 358 r0358Den 1536 768 404 2392 26 r0358Part2 r0358Part3
private theorem r0358S0N2708 : Budget r0358Packed 358 r0358Den 0 2708 5984 := @join r0358Packed 358 r0358Den 0 1536 1172 3566 2418 r0358S0N1536 r0358S1536N1172
theorem r0358 : (∑ j : Row, |coeff 358 j|) ≤ 8/10^11 :=
  close_row 358 (p:=r0358Packed) (d:=r0358Den) (b:=5984) r0358Bits r0358Scale (by decide) r0358S0N2708
#print axioms r0358
end HopfSpec.MixedReport.FrozenRows.RowBatch
