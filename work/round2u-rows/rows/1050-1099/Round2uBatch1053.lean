import Round2uBatch1053P0
import Round2uBatch1053P1
import Round2uBatch1053P2
import Round2uBatch1053P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1053S0N1536 : Budget r1053Packed 1053 r1053Den 0 1536 908 := @join r1053Packed 1053 r1053Den 0 768 768 48 860 r1053Part0 r1053Part1
private theorem r1053S1536N1172 : Budget r1053Packed 1053 r1053Den 1536 1172 1498 := @join r1053Packed 1053 r1053Den 1536 768 404 1473 25 r1053Part2 r1053Part3
private theorem r1053S0N2708 : Budget r1053Packed 1053 r1053Den 0 2708 2406 := @join r1053Packed 1053 r1053Den 0 1536 1172 908 1498 r1053S0N1536 r1053S1536N1172
theorem r1053 : (∑ j : Row, |coeff 1053 j|) ≤ 8/10^11 :=
  close_row 1053 (p:=r1053Packed) (d:=r1053Den) (b:=2406) r1053Bits r1053Scale (by decide) r1053S0N2708
#print axioms r1053
end HopfSpec.MixedReport.FrozenRows.RowBatch
