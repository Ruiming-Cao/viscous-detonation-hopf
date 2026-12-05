import Round2uBatch1146P0
import Round2uBatch1146P1
import Round2uBatch1146P2
import Round2uBatch1146P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1146S0N1536 : Budget r1146Packed 1146 r1146Den 0 1536 1515 := @join r1146Packed 1146 r1146Den 0 768 768 48 1467 r1146Part0 r1146Part1
private theorem r1146S1536N1172 : Budget r1146Packed 1146 r1146Den 1536 1172 2492 := @join r1146Packed 1146 r1146Den 1536 768 404 2466 26 r1146Part2 r1146Part3
private theorem r1146S0N2708 : Budget r1146Packed 1146 r1146Den 0 2708 4007 := @join r1146Packed 1146 r1146Den 0 1536 1172 1515 2492 r1146S0N1536 r1146S1536N1172
theorem r1146 : (∑ j : Row, |coeff 1146 j|) ≤ 8/10^11 :=
  close_row 1146 (p:=r1146Packed) (d:=r1146Den) (b:=4007) r1146Bits r1146Scale (by decide) r1146S0N2708
#print axioms r1146
end HopfSpec.MixedReport.FrozenRows.RowBatch
