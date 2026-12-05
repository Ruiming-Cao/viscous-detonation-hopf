import Round2uBatch2110P0
import Round2uBatch2110P1
import Round2uBatch2110P2
import Round2uBatch2110P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2110S0N1536 : Budget r2110Packed 2110 r2110Den 0 1536 96 := @join r2110Packed 2110 r2110Den 0 768 768 48 48 r2110Part0 r2110Part1
private theorem r2110S1536N1172 : Budget r2110Packed 2110 r2110Den 1536 1172 388 := @join r2110Packed 2110 r2110Den 1536 768 404 362 26 r2110Part2 r2110Part3
private theorem r2110S0N2708 : Budget r2110Packed 2110 r2110Den 0 2708 484 := @join r2110Packed 2110 r2110Den 0 1536 1172 96 388 r2110S0N1536 r2110S1536N1172
theorem r2110 : (∑ j : Row, |coeff 2110 j|) ≤ 8/10^11 :=
  close_row 2110 (p:=r2110Packed) (d:=r2110Den) (b:=484) r2110Bits r2110Scale (by decide) r2110S0N2708
#print axioms r2110
end HopfSpec.MixedReport.FrozenRows.RowBatch
