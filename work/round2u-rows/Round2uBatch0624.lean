import Round2uBatch0624P0
import Round2uBatch0624P1
import Round2uBatch0624P2
import Round2uBatch0624P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0624S0N1536 : Budget r0624Packed 624 r0624Den 0 1536 724 := @join r0624Packed 624 r0624Den 0 768 768 147 577 r0624Part0 r0624Part1
private theorem r0624S1536N1172 : Budget r0624Packed 624 r0624Den 1536 1172 614 := @join r0624Packed 624 r0624Den 1536 768 404 589 25 r0624Part2 r0624Part3
private theorem r0624S0N2708 : Budget r0624Packed 624 r0624Den 0 2708 1338 := @join r0624Packed 624 r0624Den 0 1536 1172 724 614 r0624S0N1536 r0624S1536N1172
theorem r0624 : (∑ j : Row, |coeff 624 j|) ≤ 8/10^11 :=
  close_row 624 (p:=r0624Packed) (d:=r0624Den) (b:=1338) r0624Bits r0624Scale (by decide) r0624S0N2708
#print axioms r0624
end HopfSpec.MixedReport.FrozenRows.RowBatch
