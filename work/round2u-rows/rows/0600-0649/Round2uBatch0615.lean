import Round2uBatch0615P0
import Round2uBatch0615P1
import Round2uBatch0615P2
import Round2uBatch0615P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0615S0N1536 : Budget r0615Packed 615 r0615Den 0 1536 1007 := @join r0615Packed 615 r0615Den 0 768 768 224 783 r0615Part0 r0615Part1
private theorem r0615S1536N1172 : Budget r0615Packed 615 r0615Den 1536 1172 774 := @join r0615Packed 615 r0615Den 1536 768 404 749 25 r0615Part2 r0615Part3
private theorem r0615S0N2708 : Budget r0615Packed 615 r0615Den 0 2708 1781 := @join r0615Packed 615 r0615Den 0 1536 1172 1007 774 r0615S0N1536 r0615S1536N1172
theorem r0615 : (∑ j : Row, |coeff 615 j|) ≤ 8/10^11 :=
  close_row 615 (p:=r0615Packed) (d:=r0615Den) (b:=1781) r0615Bits r0615Scale (by decide) r0615S0N2708
#print axioms r0615
end HopfSpec.MixedReport.FrozenRows.RowBatch
