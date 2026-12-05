import Round2uBatch1274P0
import Round2uBatch1274P1
import Round2uBatch1274P2
import Round2uBatch1274P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1274S0N1536 : Budget r1274Packed 1274 r1274Den 0 1536 1075 := @join r1274Packed 1274 r1274Den 0 768 768 48 1027 r1274Part0 r1274Part1
private theorem r1274S1536N1172 : Budget r1274Packed 1274 r1274Den 1536 1172 2373 := @join r1274Packed 1274 r1274Den 1536 768 404 2347 26 r1274Part2 r1274Part3
private theorem r1274S0N2708 : Budget r1274Packed 1274 r1274Den 0 2708 3448 := @join r1274Packed 1274 r1274Den 0 1536 1172 1075 2373 r1274S0N1536 r1274S1536N1172
theorem r1274 : (∑ j : Row, |coeff 1274 j|) ≤ 8/10^11 :=
  close_row 1274 (p:=r1274Packed) (d:=r1274Den) (b:=3448) r1274Bits r1274Scale (by decide) r1274S0N2708
#print axioms r1274
end HopfSpec.MixedReport.FrozenRows.RowBatch
