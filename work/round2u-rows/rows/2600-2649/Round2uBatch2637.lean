import Round2uBatch2637P0
import Round2uBatch2637P1
import Round2uBatch2637P2
import Round2uBatch2637P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2637S0N1536 : Budget r2637Packed 2637 r2637Den 0 1536 96 := @join r2637Packed 2637 r2637Den 0 768 768 48 48 r2637Part0 r2637Part1
private theorem r2637S1536N1172 : Budget r2637Packed 2637 r2637Den 1536 1172 1529 := @join r2637Packed 2637 r2637Den 1536 768 404 48 1481 r2637Part2 r2637Part3
private theorem r2637S0N2708 : Budget r2637Packed 2637 r2637Den 0 2708 1625 := @join r2637Packed 2637 r2637Den 0 1536 1172 96 1529 r2637S0N1536 r2637S1536N1172
theorem r2637 : (∑ j : Row, |coeff 2637 j|) ≤ 8/10^11 :=
  close_row 2637 (p:=r2637Packed) (d:=r2637Den) (b:=1625) r2637Bits r2637Scale (by decide) r2637S0N2708
#print axioms r2637
end HopfSpec.MixedReport.FrozenRows.RowBatch
