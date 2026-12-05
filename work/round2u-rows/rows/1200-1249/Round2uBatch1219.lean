import Round2uBatch1219P0
import Round2uBatch1219P1
import Round2uBatch1219P2
import Round2uBatch1219P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1219S0N1536 : Budget r1219Packed 1219 r1219Den 0 1536 470 := @join r1219Packed 1219 r1219Den 0 768 768 48 422 r1219Part0 r1219Part1
private theorem r1219S1536N1172 : Budget r1219Packed 1219 r1219Den 1536 1172 775 := @join r1219Packed 1219 r1219Den 1536 768 404 750 25 r1219Part2 r1219Part3
private theorem r1219S0N2708 : Budget r1219Packed 1219 r1219Den 0 2708 1245 := @join r1219Packed 1219 r1219Den 0 1536 1172 470 775 r1219S0N1536 r1219S1536N1172
theorem r1219 : (∑ j : Row, |coeff 1219 j|) ≤ 8/10^11 :=
  close_row 1219 (p:=r1219Packed) (d:=r1219Den) (b:=1245) r1219Bits r1219Scale (by decide) r1219S0N2708
#print axioms r1219
end HopfSpec.MixedReport.FrozenRows.RowBatch
