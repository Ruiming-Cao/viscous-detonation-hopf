import Round2uBatch1433P0
import Round2uBatch1433P1
import Round2uBatch1433P2
import Round2uBatch1433P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1433S0N1536 : Budget r1433Packed 1433 r1433Den 0 1536 309 := @join r1433Packed 1433 r1433Den 0 768 768 48 261 r1433Part0 r1433Part1
private theorem r1433S1536N1172 : Budget r1433Packed 1433 r1433Den 1536 1172 1436 := @join r1433Packed 1433 r1433Den 1536 768 404 1411 25 r1433Part2 r1433Part3
private theorem r1433S0N2708 : Budget r1433Packed 1433 r1433Den 0 2708 1745 := @join r1433Packed 1433 r1433Den 0 1536 1172 309 1436 r1433S0N1536 r1433S1536N1172
theorem r1433 : (∑ j : Row, |coeff 1433 j|) ≤ 8/10^11 :=
  close_row 1433 (p:=r1433Packed) (d:=r1433Den) (b:=1745) r1433Bits r1433Scale (by decide) r1433S0N2708
#print axioms r1433
end HopfSpec.MixedReport.FrozenRows.RowBatch
