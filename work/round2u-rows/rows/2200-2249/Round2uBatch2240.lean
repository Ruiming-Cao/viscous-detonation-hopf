import Round2uBatch2240P0
import Round2uBatch2240P1
import Round2uBatch2240P2
import Round2uBatch2240P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2240S0N1536 : Budget r2240Packed 2240 r2240Den 0 1536 96 := @join r2240Packed 2240 r2240Den 0 768 768 48 48 r2240Part0 r2240Part1
private theorem r2240S1536N1172 : Budget r2240Packed 2240 r2240Den 1536 1172 102 := @join r2240Packed 2240 r2240Den 1536 768 404 73 29 r2240Part2 r2240Part3
private theorem r2240S0N2708 : Budget r2240Packed 2240 r2240Den 0 2708 198 := @join r2240Packed 2240 r2240Den 0 1536 1172 96 102 r2240S0N1536 r2240S1536N1172
theorem r2240 : (∑ j : Row, |coeff 2240 j|) ≤ 8/10^11 :=
  close_row 2240 (p:=r2240Packed) (d:=r2240Den) (b:=198) r2240Bits r2240Scale (by decide) r2240S0N2708
#print axioms r2240
end HopfSpec.MixedReport.FrozenRows.RowBatch
