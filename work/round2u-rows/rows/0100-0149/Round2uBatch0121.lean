import Round2uBatch0121P0
import Round2uBatch0121P1
import Round2uBatch0121P2
import Round2uBatch0121P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0121S0N1536 : Budget r0121Packed 121 r0121Den 0 1536 2445 := @join r0121Packed 121 r0121Den 0 768 768 1081 1364 r0121Part0 r0121Part1
private theorem r0121S1536N1172 : Budget r0121Packed 121 r0121Den 1536 1172 1372 := @join r0121Packed 121 r0121Den 1536 768 404 1347 25 r0121Part2 r0121Part3
private theorem r0121S0N2708 : Budget r0121Packed 121 r0121Den 0 2708 3817 := @join r0121Packed 121 r0121Den 0 1536 1172 2445 1372 r0121S0N1536 r0121S1536N1172
theorem r0121 : (∑ j : Row, |coeff 121 j|) ≤ 8/10^11 :=
  close_row 121 (p:=r0121Packed) (d:=r0121Den) (b:=3817) r0121Bits r0121Scale (by decide) r0121S0N2708
#print axioms r0121
end HopfSpec.MixedReport.FrozenRows.RowBatch
