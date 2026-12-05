import Round2uBatch1178P0
import Round2uBatch1178P1
import Round2uBatch1178P2
import Round2uBatch1178P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1178S0N1536 : Budget r1178Packed 1178 r1178Den 0 1536 1338 := @join r1178Packed 1178 r1178Den 0 768 768 48 1290 r1178Part0 r1178Part1
private theorem r1178S1536N1172 : Budget r1178Packed 1178 r1178Den 1536 1172 2529 := @join r1178Packed 1178 r1178Den 1536 768 404 2504 25 r1178Part2 r1178Part3
private theorem r1178S0N2708 : Budget r1178Packed 1178 r1178Den 0 2708 3867 := @join r1178Packed 1178 r1178Den 0 1536 1172 1338 2529 r1178S0N1536 r1178S1536N1172
theorem r1178 : (∑ j : Row, |coeff 1178 j|) ≤ 8/10^11 :=
  close_row 1178 (p:=r1178Packed) (d:=r1178Den) (b:=3867) r1178Bits r1178Scale (by decide) r1178S0N2708
#print axioms r1178
end HopfSpec.MixedReport.FrozenRows.RowBatch
