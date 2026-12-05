import Round2uBatch1331P0
import Round2uBatch1331P1
import Round2uBatch1331P2
import Round2uBatch1331P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1331S0N1536 : Budget r1331Packed 1331 r1331Den 0 1536 330 := @join r1331Packed 1331 r1331Den 0 768 768 48 282 r1331Part0 r1331Part1
private theorem r1331S1536N1172 : Budget r1331Packed 1331 r1331Den 1536 1172 772 := @join r1331Packed 1331 r1331Den 1536 768 404 747 25 r1331Part2 r1331Part3
private theorem r1331S0N2708 : Budget r1331Packed 1331 r1331Den 0 2708 1102 := @join r1331Packed 1331 r1331Den 0 1536 1172 330 772 r1331S0N1536 r1331S1536N1172
theorem r1331 : (∑ j : Row, |coeff 1331 j|) ≤ 8/10^11 :=
  close_row 1331 (p:=r1331Packed) (d:=r1331Den) (b:=1102) r1331Bits r1331Scale (by decide) r1331S0N2708
#print axioms r1331
end HopfSpec.MixedReport.FrozenRows.RowBatch
