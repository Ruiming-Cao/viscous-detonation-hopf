import Round2uBatch0057P0
import Round2uBatch0057P1
import Round2uBatch0057P2
import Round2uBatch0057P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0057S0N1536 : Budget r0057Packed 57 r0057Den 0 1536 2488 := @join r0057Packed 57 r0057Den 0 768 768 1185 1303 r0057Part0 r0057Part1
private theorem r0057S1536N1172 : Budget r0057Packed 57 r0057Den 1536 1172 1373 := @join r0057Packed 57 r0057Den 1536 768 404 1348 25 r0057Part2 r0057Part3
private theorem r0057S0N2708 : Budget r0057Packed 57 r0057Den 0 2708 3861 := @join r0057Packed 57 r0057Den 0 1536 1172 2488 1373 r0057S0N1536 r0057S1536N1172
theorem r0057 : (∑ j : Row, |coeff 57 j|) ≤ 8/10^11 :=
  close_row 57 (p:=r0057Packed) (d:=r0057Den) (b:=3861) r0057Bits r0057Scale (by decide) r0057S0N2708
#print axioms r0057
end HopfSpec.MixedReport.FrozenRows.RowBatch
