import Round2uBatch1624P0
import Round2uBatch1624P1
import Round2uBatch1624P2
import Round2uBatch1624P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1624S0N1536 : Budget r1624Packed 1624 r1624Den 0 1536 96 := @join r1624Packed 1624 r1624Den 0 768 768 48 48 r1624Part0 r1624Part1
private theorem r1624S1536N1172 : Budget r1624Packed 1624 r1624Den 1536 1172 516 := @join r1624Packed 1624 r1624Den 1536 768 404 491 25 r1624Part2 r1624Part3
private theorem r1624S0N2708 : Budget r1624Packed 1624 r1624Den 0 2708 612 := @join r1624Packed 1624 r1624Den 0 1536 1172 96 516 r1624S0N1536 r1624S1536N1172
theorem r1624 : (∑ j : Row, |coeff 1624 j|) ≤ 8/10^11 :=
  close_row 1624 (p:=r1624Packed) (d:=r1624Den) (b:=612) r1624Bits r1624Scale (by decide) r1624S0N2708
#print axioms r1624
end HopfSpec.MixedReport.FrozenRows.RowBatch
