import Round2uBatch1758P0
import Round2uBatch1758P1
import Round2uBatch1758P2
import Round2uBatch1758P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1758S0N1536 : Budget r1758Packed 1758 r1758Den 0 1536 96 := @join r1758Packed 1758 r1758Den 0 768 768 48 48 r1758Part0 r1758Part1
private theorem r1758S1536N1172 : Budget r1758Packed 1758 r1758Den 1536 1172 1498 := @join r1758Packed 1758 r1758Den 1536 768 404 1472 26 r1758Part2 r1758Part3
private theorem r1758S0N2708 : Budget r1758Packed 1758 r1758Den 0 2708 1594 := @join r1758Packed 1758 r1758Den 0 1536 1172 96 1498 r1758S0N1536 r1758S1536N1172
theorem r1758 : (∑ j : Row, |coeff 1758 j|) ≤ 8/10^11 :=
  close_row 1758 (p:=r1758Packed) (d:=r1758Den) (b:=1594) r1758Bits r1758Scale (by decide) r1758S0N2708
#print axioms r1758
end HopfSpec.MixedReport.FrozenRows.RowBatch
