import Round2uBatch0963P0
import Round2uBatch0963P1
import Round2uBatch0963P2
import Round2uBatch0963P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0963S0N1536 : Budget r0963Packed 963 r0963Den 0 1536 679 := @join r0963Packed 963 r0963Den 0 768 768 48 631 r0963Part0 r0963Part1
private theorem r0963S1536N1172 : Budget r0963Packed 963 r0963Den 1536 1172 790 := @join r0963Packed 963 r0963Den 1536 768 404 765 25 r0963Part2 r0963Part3
private theorem r0963S0N2708 : Budget r0963Packed 963 r0963Den 0 2708 1469 := @join r0963Packed 963 r0963Den 0 1536 1172 679 790 r0963S0N1536 r0963S1536N1172
theorem r0963 : (∑ j : Row, |coeff 963 j|) ≤ 8/10^11 :=
  close_row 963 (p:=r0963Packed) (d:=r0963Den) (b:=1469) r0963Bits r0963Scale (by decide) r0963S0N2708
#print axioms r0963
end HopfSpec.MixedReport.FrozenRows.RowBatch
