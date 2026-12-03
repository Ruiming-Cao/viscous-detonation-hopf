import Round2uBatch0304P0
import Round2uBatch0304P1
import Round2uBatch0304P2
import Round2uBatch0304P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0304S0N1536 : Budget r0304Packed 304 r0304Den 0 1536 915 := @join r0304Packed 304 r0304Den 0 768 768 352 563 r0304Part0 r0304Part1
private theorem r0304S1536N1172 : Budget r0304Packed 304 r0304Den 1536 1172 641 := @join r0304Packed 304 r0304Den 1536 768 404 616 25 r0304Part2 r0304Part3
private theorem r0304S0N2708 : Budget r0304Packed 304 r0304Den 0 2708 1556 := @join r0304Packed 304 r0304Den 0 1536 1172 915 641 r0304S0N1536 r0304S1536N1172
theorem r0304 : (∑ j : Row, |coeff 304 j|) ≤ 8/10^11 :=
  close_row 304 (p:=r0304Packed) (d:=r0304Den) (b:=1556) r0304Bits r0304Scale (by decide) r0304S0N2708
#print axioms r0304
end HopfSpec.MixedReport.FrozenRows.RowBatch
