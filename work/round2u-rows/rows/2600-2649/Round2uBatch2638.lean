import Round2uBatch2638P0
import Round2uBatch2638P1
import Round2uBatch2638P2
import Round2uBatch2638P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2638S0N1536 : Budget r2638Packed 2638 r2638Den 0 1536 96 := @join r2638Packed 2638 r2638Den 0 768 768 48 48 r2638Part0 r2638Part1
private theorem r2638S1536N1172 : Budget r2638Packed 2638 r2638Den 1536 1172 3619 := @join r2638Packed 2638 r2638Den 1536 768 404 48 3571 r2638Part2 r2638Part3
private theorem r2638S0N2708 : Budget r2638Packed 2638 r2638Den 0 2708 3715 := @join r2638Packed 2638 r2638Den 0 1536 1172 96 3619 r2638S0N1536 r2638S1536N1172
theorem r2638 : (∑ j : Row, |coeff 2638 j|) ≤ 8/10^11 :=
  close_row 2638 (p:=r2638Packed) (d:=r2638Den) (b:=3715) r2638Bits r2638Scale (by decide) r2638S0N2708
#print axioms r2638
end HopfSpec.MixedReport.FrozenRows.RowBatch
