import Round2uBatch0576P0
import Round2uBatch0576P1
import Round2uBatch0576P2
import Round2uBatch0576P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0576S0N1536 : Budget r0576Packed 576 r0576Den 0 1536 754 := @join r0576Packed 576 r0576Den 0 768 768 178 576 r0576Part0 r0576Part1
private theorem r0576S1536N1172 : Budget r0576Packed 576 r0576Den 1536 1172 608 := @join r0576Packed 576 r0576Den 1536 768 404 583 25 r0576Part2 r0576Part3
private theorem r0576S0N2708 : Budget r0576Packed 576 r0576Den 0 2708 1362 := @join r0576Packed 576 r0576Den 0 1536 1172 754 608 r0576S0N1536 r0576S1536N1172
theorem r0576 : (∑ j : Row, |coeff 576 j|) ≤ 8/10^11 :=
  close_row 576 (p:=r0576Packed) (d:=r0576Den) (b:=1362) r0576Bits r0576Scale (by decide) r0576S0N2708
#print axioms r0576
end HopfSpec.MixedReport.FrozenRows.RowBatch
