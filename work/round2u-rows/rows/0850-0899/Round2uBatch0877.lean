import Round2uBatch0877P0
import Round2uBatch0877P1
import Round2uBatch0877P2
import Round2uBatch0877P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0877S0N1536 : Budget r0877Packed 877 r0877Den 0 1536 1261 := @join r0877Packed 877 r0877Den 0 768 768 48 1213 r0877Part0 r0877Part1
private theorem r0877S1536N1172 : Budget r0877Packed 877 r0877Den 1536 1172 1382 := @join r0877Packed 877 r0877Den 1536 768 404 1357 25 r0877Part2 r0877Part3
private theorem r0877S0N2708 : Budget r0877Packed 877 r0877Den 0 2708 2643 := @join r0877Packed 877 r0877Den 0 1536 1172 1261 1382 r0877S0N1536 r0877S1536N1172
theorem r0877 : (∑ j : Row, |coeff 877 j|) ≤ 8/10^11 :=
  close_row 877 (p:=r0877Packed) (d:=r0877Den) (b:=2643) r0877Bits r0877Scale (by decide) r0877S0N2708
#print axioms r0877
end HopfSpec.MixedReport.FrozenRows.RowBatch
