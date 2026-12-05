import Round2uBatch2624P0
import Round2uBatch2624P1
import Round2uBatch2624P2
import Round2uBatch2624P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2624S0N1536 : Budget r2624Packed 2624 r2624Den 0 1536 96 := @join r2624Packed 2624 r2624Den 0 768 768 48 48 r2624Part0 r2624Part1
private theorem r2624S1536N1172 : Budget r2624Packed 2624 r2624Den 1536 1172 479 := @join r2624Packed 2624 r2624Den 1536 768 404 48 431 r2624Part2 r2624Part3
private theorem r2624S0N2708 : Budget r2624Packed 2624 r2624Den 0 2708 575 := @join r2624Packed 2624 r2624Den 0 1536 1172 96 479 r2624S0N1536 r2624S1536N1172
theorem r2624 : (∑ j : Row, |coeff 2624 j|) ≤ 8/10^11 :=
  close_row 2624 (p:=r2624Packed) (d:=r2624Den) (b:=575) r2624Bits r2624Scale (by decide) r2624S0N2708
#print axioms r2624
end HopfSpec.MixedReport.FrozenRows.RowBatch
