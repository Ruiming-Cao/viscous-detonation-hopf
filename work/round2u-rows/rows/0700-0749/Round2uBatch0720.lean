import Round2uBatch0720P0
import Round2uBatch0720P1
import Round2uBatch0720P2
import Round2uBatch0720P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0720S0N1536 : Budget r0720Packed 720 r0720Den 0 1536 668 := @join r0720Packed 720 r0720Den 0 768 768 86 582 r0720Part0 r0720Part1
private theorem r0720S1536N1172 : Budget r0720Packed 720 r0720Den 1536 1172 615 := @join r0720Packed 720 r0720Den 1536 768 404 590 25 r0720Part2 r0720Part3
private theorem r0720S0N2708 : Budget r0720Packed 720 r0720Den 0 2708 1283 := @join r0720Packed 720 r0720Den 0 1536 1172 668 615 r0720S0N1536 r0720S1536N1172
theorem r0720 : (∑ j : Row, |coeff 720 j|) ≤ 8/10^11 :=
  close_row 720 (p:=r0720Packed) (d:=r0720Den) (b:=1283) r0720Bits r0720Scale (by decide) r0720S0N2708
#print axioms r0720
end HopfSpec.MixedReport.FrozenRows.RowBatch
