import Round2uBatch2193P0
import Round2uBatch2193P1
import Round2uBatch2193P2
import Round2uBatch2193P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2193S0N1536 : Budget r2193Packed 2193 r2193Den 0 1536 96 := @join r2193Packed 2193 r2193Den 0 768 768 48 48 r2193Part0 r2193Part1
private theorem r2193S1536N1172 : Budget r2193Packed 2193 r2193Den 1536 1172 153 := @join r2193Packed 2193 r2193Den 1536 768 404 128 25 r2193Part2 r2193Part3
private theorem r2193S0N2708 : Budget r2193Packed 2193 r2193Den 0 2708 249 := @join r2193Packed 2193 r2193Den 0 1536 1172 96 153 r2193S0N1536 r2193S1536N1172
theorem r2193 : (∑ j : Row, |coeff 2193 j|) ≤ 8/10^11 :=
  close_row 2193 (p:=r2193Packed) (d:=r2193Den) (b:=249) r2193Bits r2193Scale (by decide) r2193S0N2708
#print axioms r2193
end HopfSpec.MixedReport.FrozenRows.RowBatch
