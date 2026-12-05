import Round2uBatch0941P0
import Round2uBatch0941P1
import Round2uBatch0941P2
import Round2uBatch0941P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0941S0N1536 : Budget r0941Packed 941 r0941Den 0 1536 1197 := @join r0941Packed 941 r0941Den 0 768 768 48 1149 r0941Part0 r0941Part1
private theorem r0941S1536N1172 : Budget r0941Packed 941 r0941Den 1536 1172 1327 := @join r0941Packed 941 r0941Den 1536 768 404 1302 25 r0941Part2 r0941Part3
private theorem r0941S0N2708 : Budget r0941Packed 941 r0941Den 0 2708 2524 := @join r0941Packed 941 r0941Den 0 1536 1172 1197 1327 r0941S0N1536 r0941S1536N1172
theorem r0941 : (∑ j : Row, |coeff 941 j|) ≤ 8/10^11 :=
  close_row 941 (p:=r0941Packed) (d:=r0941Den) (b:=2524) r0941Bits r0941Scale (by decide) r0941S0N2708
#print axioms r0941
end HopfSpec.MixedReport.FrozenRows.RowBatch
