import Round2uBatch1352P0
import Round2uBatch1352P1
import Round2uBatch1352P2
import Round2uBatch1352P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1352S0N1536 : Budget r1352Packed 1352 r1352Den 0 1536 249 := @join r1352Packed 1352 r1352Den 0 768 768 48 201 r1352Part0 r1352Part1
private theorem r1352S1536N1172 : Budget r1352Packed 1352 r1352Den 1536 1172 572 := @join r1352Packed 1352 r1352Den 1536 768 404 547 25 r1352Part2 r1352Part3
private theorem r1352S0N2708 : Budget r1352Packed 1352 r1352Den 0 2708 821 := @join r1352Packed 1352 r1352Den 0 1536 1172 249 572 r1352S0N1536 r1352S1536N1172
theorem r1352 : (∑ j : Row, |coeff 1352 j|) ≤ 8/10^11 :=
  close_row 1352 (p:=r1352Packed) (d:=r1352Den) (b:=821) r1352Bits r1352Scale (by decide) r1352S0N2708
#print axioms r1352
end HopfSpec.MixedReport.FrozenRows.RowBatch
