import Round2uBatch0203P0
import Round2uBatch0203P1
import Round2uBatch0203P2
import Round2uBatch0203P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0203S0N1536 : Budget r0203Packed 203 r0203Den 0 1536 1340 := @join r0203Packed 203 r0203Den 0 768 768 605 735 r0203Part0 r0203Part1
private theorem r0203S1536N1172 : Budget r0203Packed 203 r0203Den 1536 1172 730 := @join r0203Packed 203 r0203Den 1536 768 404 705 25 r0203Part2 r0203Part3
private theorem r0203S0N2708 : Budget r0203Packed 203 r0203Den 0 2708 2070 := @join r0203Packed 203 r0203Den 0 1536 1172 1340 730 r0203S0N1536 r0203S1536N1172
theorem r0203 : (∑ j : Row, |coeff 203 j|) ≤ 8/10^11 :=
  close_row 203 (p:=r0203Packed) (d:=r0203Den) (b:=2070) r0203Bits r0203Scale (by decide) r0203S0N2708
#print axioms r0203
end HopfSpec.MixedReport.FrozenRows.RowBatch
