import Round2uBatch1183P0
import Round2uBatch1183P1
import Round2uBatch1183P2
import Round2uBatch1183P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1183S0N1536 : Budget r1183Packed 1183 r1183Den 0 1536 461 := @join r1183Packed 1183 r1183Den 0 768 768 48 413 r1183Part0 r1183Part1
private theorem r1183S1536N1172 : Budget r1183Packed 1183 r1183Den 1536 1172 832 := @join r1183Packed 1183 r1183Den 1536 768 404 807 25 r1183Part2 r1183Part3
private theorem r1183S0N2708 : Budget r1183Packed 1183 r1183Den 0 2708 1293 := @join r1183Packed 1183 r1183Den 0 1536 1172 461 832 r1183S0N1536 r1183S1536N1172
theorem r1183 : (∑ j : Row, |coeff 1183 j|) ≤ 8/10^11 :=
  close_row 1183 (p:=r1183Packed) (d:=r1183Den) (b:=1293) r1183Bits r1183Scale (by decide) r1183S0N2708
#print axioms r1183
end HopfSpec.MixedReport.FrozenRows.RowBatch
