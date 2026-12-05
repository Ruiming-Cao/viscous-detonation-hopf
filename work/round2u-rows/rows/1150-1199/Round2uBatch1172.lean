import Round2uBatch1172P0
import Round2uBatch1172P1
import Round2uBatch1172P2
import Round2uBatch1172P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1172S0N1536 : Budget r1172Packed 1172 r1172Den 0 1536 371 := @join r1172Packed 1172 r1172Den 0 768 768 48 323 r1172Part0 r1172Part1
private theorem r1172S1536N1172 : Budget r1172Packed 1172 r1172Den 1536 1172 642 := @join r1172Packed 1172 r1172Den 1536 768 404 617 25 r1172Part2 r1172Part3
private theorem r1172S0N2708 : Budget r1172Packed 1172 r1172Den 0 2708 1013 := @join r1172Packed 1172 r1172Den 0 1536 1172 371 642 r1172S0N1536 r1172S1536N1172
theorem r1172 : (∑ j : Row, |coeff 1172 j|) ≤ 8/10^11 :=
  close_row 1172 (p:=r1172Packed) (d:=r1172Den) (b:=1013) r1172Bits r1172Scale (by decide) r1172S0N2708
#print axioms r1172
end HopfSpec.MixedReport.FrozenRows.RowBatch
