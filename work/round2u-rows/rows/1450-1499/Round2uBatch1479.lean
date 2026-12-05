import Round2uBatch1479P0
import Round2uBatch1479P1
import Round2uBatch1479P2
import Round2uBatch1479P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1479S0N1536 : Budget r1479Packed 1479 r1479Den 0 1536 193 := @join r1479Packed 1479 r1479Den 0 768 768 48 145 r1479Part0 r1479Part1
private theorem r1479S1536N1172 : Budget r1479Packed 1479 r1479Den 1536 1172 760 := @join r1479Packed 1479 r1479Den 1536 768 404 735 25 r1479Part2 r1479Part3
private theorem r1479S0N2708 : Budget r1479Packed 1479 r1479Den 0 2708 953 := @join r1479Packed 1479 r1479Den 0 1536 1172 193 760 r1479S0N1536 r1479S1536N1172
theorem r1479 : (∑ j : Row, |coeff 1479 j|) ≤ 8/10^11 :=
  close_row 1479 (p:=r1479Packed) (d:=r1479Den) (b:=953) r1479Bits r1479Scale (by decide) r1479S0N2708
#print axioms r1479
end HopfSpec.MixedReport.FrozenRows.RowBatch
