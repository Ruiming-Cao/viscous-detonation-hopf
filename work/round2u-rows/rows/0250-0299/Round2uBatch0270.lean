import Round2uBatch0270P0
import Round2uBatch0270P1
import Round2uBatch0270P2
import Round2uBatch0270P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0270S0N1536 : Budget r0270Packed 270 r0270Den 0 1536 3867 := @join r0270Packed 270 r0270Den 0 768 768 1537 2330 r0270Part0 r0270Part1
private theorem r0270S1536N1172 : Budget r0270Packed 270 r0270Den 1536 1172 2200 := @join r0270Packed 270 r0270Den 1536 768 404 2175 25 r0270Part2 r0270Part3
private theorem r0270S0N2708 : Budget r0270Packed 270 r0270Den 0 2708 6067 := @join r0270Packed 270 r0270Den 0 1536 1172 3867 2200 r0270S0N1536 r0270S1536N1172
theorem r0270 : (∑ j : Row, |coeff 270 j|) ≤ 8/10^11 :=
  close_row 270 (p:=r0270Packed) (d:=r0270Den) (b:=6067) r0270Bits r0270Scale (by decide) r0270S0N2708
#print axioms r0270
end HopfSpec.MixedReport.FrozenRows.RowBatch
