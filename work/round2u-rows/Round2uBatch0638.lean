import Round2uBatch0638P0
import Round2uBatch0638P1
import Round2uBatch0638P2
import Round2uBatch0638P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0638S0N1536 : Budget r0638Packed 638 r0638Den 0 1536 2888 := @join r0638Packed 638 r0638Den 0 768 768 461 2427 r0638Part0 r0638Part1
private theorem r0638S1536N1172 : Budget r0638Packed 638 r0638Den 1536 1172 2275 := @join r0638Packed 638 r0638Den 1536 768 404 2250 25 r0638Part2 r0638Part3
private theorem r0638S0N2708 : Budget r0638Packed 638 r0638Den 0 2708 5163 := @join r0638Packed 638 r0638Den 0 1536 1172 2888 2275 r0638S0N1536 r0638S1536N1172
theorem r0638 : (∑ j : Row, |coeff 638 j|) ≤ 8/10^11 :=
  close_row 638 (p:=r0638Packed) (d:=r0638Den) (b:=5163) r0638Bits r0638Scale (by decide) r0638S0N2708
#print axioms r0638
end HopfSpec.MixedReport.FrozenRows.RowBatch
