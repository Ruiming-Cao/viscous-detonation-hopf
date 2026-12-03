import Round2uBatch0188P0
import Round2uBatch0188P1
import Round2uBatch0188P2
import Round2uBatch0188P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0188S0N1536 : Budget r0188Packed 188 r0188Den 0 1536 1009 := @join r0188Packed 188 r0188Den 0 768 768 421 588 r0188Part0 r0188Part1
private theorem r0188S1536N1172 : Budget r0188Packed 188 r0188Den 1536 1172 619 := @join r0188Packed 188 r0188Den 1536 768 404 594 25 r0188Part2 r0188Part3
private theorem r0188S0N2708 : Budget r0188Packed 188 r0188Den 0 2708 1628 := @join r0188Packed 188 r0188Den 0 1536 1172 1009 619 r0188S0N1536 r0188S1536N1172
theorem r0188 : (∑ j : Row, |coeff 188 j|) ≤ 8/10^11 :=
  close_row 188 (p:=r0188Packed) (d:=r0188Den) (b:=1628) r0188Bits r0188Scale (by decide) r0188S0N2708
#print axioms r0188
end HopfSpec.MixedReport.FrozenRows.RowBatch
