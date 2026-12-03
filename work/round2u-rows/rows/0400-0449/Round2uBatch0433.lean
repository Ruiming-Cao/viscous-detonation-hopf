import Round2uBatch0433P0
import Round2uBatch0433P1
import Round2uBatch0433P2
import Round2uBatch0433P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0433S0N1536 : Budget r0433Packed 433 r0433Den 0 1536 1937 := @join r0433Packed 433 r0433Den 0 768 768 601 1336 r0433Part0 r0433Part1
private theorem r0433S1536N1172 : Budget r0433Packed 433 r0433Den 1536 1172 1454 := @join r0433Packed 433 r0433Den 1536 768 404 1429 25 r0433Part2 r0433Part3
private theorem r0433S0N2708 : Budget r0433Packed 433 r0433Den 0 2708 3391 := @join r0433Packed 433 r0433Den 0 1536 1172 1937 1454 r0433S0N1536 r0433S1536N1172
theorem r0433 : (∑ j : Row, |coeff 433 j|) ≤ 8/10^11 :=
  close_row 433 (p:=r0433Packed) (d:=r0433Den) (b:=3391) r0433Bits r0433Scale (by decide) r0433S0N2708
#print axioms r0433
end HopfSpec.MixedReport.FrozenRows.RowBatch
