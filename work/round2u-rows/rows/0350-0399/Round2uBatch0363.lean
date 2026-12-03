import Round2uBatch0363P0
import Round2uBatch0363P1
import Round2uBatch0363P2
import Round2uBatch0363P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0363S0N1536 : Budget r0363Packed 363 r0363Den 0 1536 1204 := @join r0363Packed 363 r0363Den 0 768 768 459 745 r0363Part0 r0363Part1
private theorem r0363S1536N1172 : Budget r0363Packed 363 r0363Den 1536 1172 797 := @join r0363Packed 363 r0363Den 1536 768 404 772 25 r0363Part2 r0363Part3
private theorem r0363S0N2708 : Budget r0363Packed 363 r0363Den 0 2708 2001 := @join r0363Packed 363 r0363Den 0 1536 1172 1204 797 r0363S0N1536 r0363S1536N1172
theorem r0363 : (∑ j : Row, |coeff 363 j|) ≤ 8/10^11 :=
  close_row 363 (p:=r0363Packed) (d:=r0363Den) (b:=2001) r0363Bits r0363Scale (by decide) r0363S0N2708
#print axioms r0363
end HopfSpec.MixedReport.FrozenRows.RowBatch
