import Round2uBatch1901P0
import Round2uBatch1901P1
import Round2uBatch1901P2
import Round2uBatch1901P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1901S0N1536 : Budget r1901Packed 1901 r1901Den 0 1536 96 := @join r1901Packed 1901 r1901Den 0 768 768 48 48 r1901Part0 r1901Part1
private theorem r1901S1536N1172 : Budget r1901Packed 1901 r1901Den 1536 1172 685 := @join r1901Packed 1901 r1901Den 1536 768 404 660 25 r1901Part2 r1901Part3
private theorem r1901S0N2708 : Budget r1901Packed 1901 r1901Den 0 2708 781 := @join r1901Packed 1901 r1901Den 0 1536 1172 96 685 r1901S0N1536 r1901S1536N1172
theorem r1901 : (∑ j : Row, |coeff 1901 j|) ≤ 8/10^11 :=
  close_row 1901 (p:=r1901Packed) (d:=r1901Den) (b:=781) r1901Bits r1901Scale (by decide) r1901S0N2708
#print axioms r1901
end HopfSpec.MixedReport.FrozenRows.RowBatch
