import Round2uBatch2274P0
import Round2uBatch2274P1
import Round2uBatch2274P2
import Round2uBatch2274P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2274S0N1536 : Budget r2274Packed 2274 r2274Den 0 1536 96 := @join r2274Packed 2274 r2274Den 0 768 768 48 48 r2274Part0 r2274Part1
private theorem r2274S1536N1172 : Budget r2274Packed 2274 r2274Den 1536 1172 279 := @join r2274Packed 2274 r2274Den 1536 768 404 146 133 r2274Part2 r2274Part3
private theorem r2274S0N2708 : Budget r2274Packed 2274 r2274Den 0 2708 375 := @join r2274Packed 2274 r2274Den 0 1536 1172 96 279 r2274S0N1536 r2274S1536N1172
theorem r2274 : (∑ j : Row, |coeff 2274 j|) ≤ 8/10^11 :=
  close_row 2274 (p:=r2274Packed) (d:=r2274Den) (b:=375) r2274Bits r2274Scale (by decide) r2274S0N2708
#print axioms r2274
end HopfSpec.MixedReport.FrozenRows.RowBatch
