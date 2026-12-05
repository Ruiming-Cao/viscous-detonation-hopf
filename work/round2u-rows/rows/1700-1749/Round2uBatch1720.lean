import Round2uBatch1720P0
import Round2uBatch1720P1
import Round2uBatch1720P2
import Round2uBatch1720P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1720S0N1536 : Budget r1720Packed 1720 r1720Den 0 1536 96 := @join r1720Packed 1720 r1720Den 0 768 768 48 48 r1720Part0 r1720Part1
private theorem r1720S1536N1172 : Budget r1720Packed 1720 r1720Den 1536 1172 453 := @join r1720Packed 1720 r1720Den 1536 768 404 428 25 r1720Part2 r1720Part3
private theorem r1720S0N2708 : Budget r1720Packed 1720 r1720Den 0 2708 549 := @join r1720Packed 1720 r1720Den 0 1536 1172 96 453 r1720S0N1536 r1720S1536N1172
theorem r1720 : (∑ j : Row, |coeff 1720 j|) ≤ 8/10^11 :=
  close_row 1720 (p:=r1720Packed) (d:=r1720Den) (b:=549) r1720Bits r1720Scale (by decide) r1720S0N2708
#print axioms r1720
end HopfSpec.MixedReport.FrozenRows.RowBatch
