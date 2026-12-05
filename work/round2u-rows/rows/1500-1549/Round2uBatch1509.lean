import Round2uBatch1509P0
import Round2uBatch1509P1
import Round2uBatch1509P2
import Round2uBatch1509P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1509S0N1536 : Budget r1509Packed 1509 r1509Den 0 1536 181 := @join r1509Packed 1509 r1509Den 0 768 768 48 133 r1509Part0 r1509Part1
private theorem r1509S1536N1172 : Budget r1509Packed 1509 r1509Den 1536 1172 1425 := @join r1509Packed 1509 r1509Den 1536 768 404 1400 25 r1509Part2 r1509Part3
private theorem r1509S0N2708 : Budget r1509Packed 1509 r1509Den 0 2708 1606 := @join r1509Packed 1509 r1509Den 0 1536 1172 181 1425 r1509S0N1536 r1509S1536N1172
theorem r1509 : (∑ j : Row, |coeff 1509 j|) ≤ 8/10^11 :=
  close_row 1509 (p:=r1509Packed) (d:=r1509Den) (b:=1606) r1509Bits r1509Scale (by decide) r1509S0N2708
#print axioms r1509
end HopfSpec.MixedReport.FrozenRows.RowBatch
