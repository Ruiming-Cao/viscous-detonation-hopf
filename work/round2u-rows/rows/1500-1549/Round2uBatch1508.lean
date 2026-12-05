import Round2uBatch1508P0
import Round2uBatch1508P1
import Round2uBatch1508P2
import Round2uBatch1508P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1508S0N1536 : Budget r1508Packed 1508 r1508Den 0 1536 117 := @join r1508Packed 1508 r1508Den 0 768 768 48 69 r1508Part0 r1508Part1
private theorem r1508S1536N1172 : Budget r1508Packed 1508 r1508Den 1536 1172 613 := @join r1508Packed 1508 r1508Den 1536 768 404 588 25 r1508Part2 r1508Part3
private theorem r1508S0N2708 : Budget r1508Packed 1508 r1508Den 0 2708 730 := @join r1508Packed 1508 r1508Den 0 1536 1172 117 613 r1508S0N1536 r1508S1536N1172
theorem r1508 : (∑ j : Row, |coeff 1508 j|) ≤ 8/10^11 :=
  close_row 1508 (p:=r1508Packed) (d:=r1508Den) (b:=730) r1508Bits r1508Scale (by decide) r1508S0N2708
#print axioms r1508
end HopfSpec.MixedReport.FrozenRows.RowBatch
