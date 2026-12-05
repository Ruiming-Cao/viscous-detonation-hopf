import Round2uBatch2111P0
import Round2uBatch2111P1
import Round2uBatch2111P2
import Round2uBatch2111P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2111S0N1536 : Budget r2111Packed 2111 r2111Den 0 1536 96 := @join r2111Packed 2111 r2111Den 0 768 768 48 48 r2111Part0 r2111Part1
private theorem r2111S1536N1172 : Budget r2111Packed 2111 r2111Den 1536 1172 198 := @join r2111Packed 2111 r2111Den 1536 768 404 173 25 r2111Part2 r2111Part3
private theorem r2111S0N2708 : Budget r2111Packed 2111 r2111Den 0 2708 294 := @join r2111Packed 2111 r2111Den 0 1536 1172 96 198 r2111S0N1536 r2111S1536N1172
theorem r2111 : (∑ j : Row, |coeff 2111 j|) ≤ 8/10^11 :=
  close_row 2111 (p:=r2111Packed) (d:=r2111Den) (b:=294) r2111Bits r2111Scale (by decide) r2111S0N2708
#print axioms r2111
end HopfSpec.MixedReport.FrozenRows.RowBatch
