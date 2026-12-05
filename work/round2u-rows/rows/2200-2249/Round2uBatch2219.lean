import Round2uBatch2219P0
import Round2uBatch2219P1
import Round2uBatch2219P2
import Round2uBatch2219P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2219S0N1536 : Budget r2219Packed 2219 r2219Den 0 1536 96 := @join r2219Packed 2219 r2219Den 0 768 768 48 48 r2219Part0 r2219Part1
private theorem r2219S1536N1172 : Budget r2219Packed 2219 r2219Den 1536 1172 135 := @join r2219Packed 2219 r2219Den 1536 768 404 108 27 r2219Part2 r2219Part3
private theorem r2219S0N2708 : Budget r2219Packed 2219 r2219Den 0 2708 231 := @join r2219Packed 2219 r2219Den 0 1536 1172 96 135 r2219S0N1536 r2219S1536N1172
theorem r2219 : (∑ j : Row, |coeff 2219 j|) ≤ 8/10^11 :=
  close_row 2219 (p:=r2219Packed) (d:=r2219Den) (b:=231) r2219Bits r2219Scale (by decide) r2219S0N2708
#print axioms r2219
end HopfSpec.MixedReport.FrozenRows.RowBatch
