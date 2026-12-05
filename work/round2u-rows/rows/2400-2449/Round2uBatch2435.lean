import Round2uBatch2435P0
import Round2uBatch2435P1
import Round2uBatch2435P2
import Round2uBatch2435P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2435S0N1536 : Budget r2435Packed 2435 r2435Den 0 1536 96 := @join r2435Packed 2435 r2435Den 0 768 768 48 48 r2435Part0 r2435Part1
private theorem r2435S1536N1172 : Budget r2435Packed 2435 r2435Den 1536 1172 1276 := @join r2435Packed 2435 r2435Den 1536 768 404 48 1228 r2435Part2 r2435Part3
private theorem r2435S0N2708 : Budget r2435Packed 2435 r2435Den 0 2708 1372 := @join r2435Packed 2435 r2435Den 0 1536 1172 96 1276 r2435S0N1536 r2435S1536N1172
theorem r2435 : (∑ j : Row, |coeff 2435 j|) ≤ 8/10^11 :=
  close_row 2435 (p:=r2435Packed) (d:=r2435Den) (b:=1372) r2435Bits r2435Scale (by decide) r2435S0N2708
#print axioms r2435
end HopfSpec.MixedReport.FrozenRows.RowBatch
