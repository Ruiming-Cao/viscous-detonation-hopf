import Round2uBatch1258P0
import Round2uBatch1258P1
import Round2uBatch1258P2
import Round2uBatch1258P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1258S0N1536 : Budget r1258Packed 1258 r1258Den 0 1536 1056 := @join r1258Packed 1258 r1258Den 0 768 768 48 1008 r1258Part0 r1258Part1
private theorem r1258S1536N1172 : Budget r1258Packed 1258 r1258Den 1536 1172 2375 := @join r1258Packed 1258 r1258Den 1536 768 404 2350 25 r1258Part2 r1258Part3
private theorem r1258S0N2708 : Budget r1258Packed 1258 r1258Den 0 2708 3431 := @join r1258Packed 1258 r1258Den 0 1536 1172 1056 2375 r1258S0N1536 r1258S1536N1172
theorem r1258 : (∑ j : Row, |coeff 1258 j|) ≤ 8/10^11 :=
  close_row 1258 (p:=r1258Packed) (d:=r1258Den) (b:=3431) r1258Bits r1258Scale (by decide) r1258S0N2708
#print axioms r1258
end HopfSpec.MixedReport.FrozenRows.RowBatch
