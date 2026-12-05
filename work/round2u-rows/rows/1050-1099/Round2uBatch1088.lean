import Round2uBatch1088P0
import Round2uBatch1088P1
import Round2uBatch1088P2
import Round2uBatch1088P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1088S0N1536 : Budget r1088Packed 1088 r1088Den 0 1536 392 := @join r1088Packed 1088 r1088Den 0 768 768 48 344 r1088Part0 r1088Part1
private theorem r1088S1536N1172 : Budget r1088Packed 1088 r1088Den 1536 1172 625 := @join r1088Packed 1088 r1088Den 1536 768 404 600 25 r1088Part2 r1088Part3
private theorem r1088S0N2708 : Budget r1088Packed 1088 r1088Den 0 2708 1017 := @join r1088Packed 1088 r1088Den 0 1536 1172 392 625 r1088S0N1536 r1088S1536N1172
theorem r1088 : (∑ j : Row, |coeff 1088 j|) ≤ 8/10^11 :=
  close_row 1088 (p:=r1088Packed) (d:=r1088Den) (b:=1017) r1088Bits r1088Scale (by decide) r1088S0N2708
#print axioms r1088
end HopfSpec.MixedReport.FrozenRows.RowBatch
