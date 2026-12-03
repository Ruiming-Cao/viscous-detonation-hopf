import Round2uBatch0274P0
import Round2uBatch0274P1
import Round2uBatch0274P2
import Round2uBatch0274P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0274S0N1536 : Budget r0274Packed 274 r0274Den 0 1536 3915 := @join r0274Packed 274 r0274Den 0 768 768 1523 2392 r0274Part0 r0274Part1
private theorem r0274S1536N1172 : Budget r0274Packed 274 r0274Den 1536 1172 2421 := @join r0274Packed 274 r0274Den 1536 768 404 2396 25 r0274Part2 r0274Part3
private theorem r0274S0N2708 : Budget r0274Packed 274 r0274Den 0 2708 6336 := @join r0274Packed 274 r0274Den 0 1536 1172 3915 2421 r0274S0N1536 r0274S1536N1172
theorem r0274 : (∑ j : Row, |coeff 274 j|) ≤ 8/10^11 :=
  close_row 274 (p:=r0274Packed) (d:=r0274Den) (b:=6336) r0274Bits r0274Scale (by decide) r0274S0N2708
#print axioms r0274
end HopfSpec.MixedReport.FrozenRows.RowBatch
