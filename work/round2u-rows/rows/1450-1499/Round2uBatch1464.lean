import Round2uBatch1464P0
import Round2uBatch1464P1
import Round2uBatch1464P2
import Round2uBatch1464P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1464S0N1536 : Budget r1464Packed 1464 r1464Den 0 1536 157 := @join r1464Packed 1464 r1464Den 0 768 768 48 109 r1464Part0 r1464Part1
private theorem r1464S1536N1172 : Budget r1464Packed 1464 r1464Den 1536 1172 591 := @join r1464Packed 1464 r1464Den 1536 768 404 566 25 r1464Part2 r1464Part3
private theorem r1464S0N2708 : Budget r1464Packed 1464 r1464Den 0 2708 748 := @join r1464Packed 1464 r1464Den 0 1536 1172 157 591 r1464S0N1536 r1464S1536N1172
theorem r1464 : (∑ j : Row, |coeff 1464 j|) ≤ 8/10^11 :=
  close_row 1464 (p:=r1464Packed) (d:=r1464Den) (b:=748) r1464Bits r1464Scale (by decide) r1464S0N2708
#print axioms r1464
end HopfSpec.MixedReport.FrozenRows.RowBatch
