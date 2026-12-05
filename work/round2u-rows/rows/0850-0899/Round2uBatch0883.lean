import Round2uBatch0883P0
import Round2uBatch0883P1
import Round2uBatch0883P2
import Round2uBatch0883P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0883S0N1536 : Budget r0883Packed 883 r0883Den 0 1536 728 := @join r0883Packed 883 r0883Den 0 768 768 48 680 r0883Part0 r0883Part1
private theorem r0883S1536N1172 : Budget r0883Packed 883 r0883Den 1536 1172 752 := @join r0883Packed 883 r0883Den 1536 768 404 727 25 r0883Part2 r0883Part3
private theorem r0883S0N2708 : Budget r0883Packed 883 r0883Den 0 2708 1480 := @join r0883Packed 883 r0883Den 0 1536 1172 728 752 r0883S0N1536 r0883S1536N1172
theorem r0883 : (∑ j : Row, |coeff 883 j|) ≤ 8/10^11 :=
  close_row 883 (p:=r0883Packed) (d:=r0883Den) (b:=1480) r0883Bits r0883Scale (by decide) r0883S0N2708
#print axioms r0883
end HopfSpec.MixedReport.FrozenRows.RowBatch
