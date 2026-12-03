import Round2uBatch0261P0
import Round2uBatch0261P1
import Round2uBatch0261P2
import Round2uBatch0261P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0261S0N1536 : Budget r0261Packed 261 r0261Den 0 1536 2156 := @join r0261Packed 261 r0261Den 0 768 768 869 1287 r0261Part0 r0261Part1
private theorem r0261S1536N1172 : Budget r0261Packed 261 r0261Den 1536 1172 1323 := @join r0261Packed 261 r0261Den 1536 768 404 1298 25 r0261Part2 r0261Part3
private theorem r0261S0N2708 : Budget r0261Packed 261 r0261Den 0 2708 3479 := @join r0261Packed 261 r0261Den 0 1536 1172 2156 1323 r0261S0N1536 r0261S1536N1172
theorem r0261 : (∑ j : Row, |coeff 261 j|) ≤ 8/10^11 :=
  close_row 261 (p:=r0261Packed) (d:=r0261Den) (b:=3479) r0261Bits r0261Scale (by decide) r0261S0N2708
#print axioms r0261
end HopfSpec.MixedReport.FrozenRows.RowBatch
