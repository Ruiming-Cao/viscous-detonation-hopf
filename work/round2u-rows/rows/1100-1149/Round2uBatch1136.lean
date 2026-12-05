import Round2uBatch1136P0
import Round2uBatch1136P1
import Round2uBatch1136P2
import Round2uBatch1136P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1136S0N1536 : Budget r1136Packed 1136 r1136Den 0 1536 382 := @join r1136Packed 1136 r1136Den 0 768 768 48 334 r1136Part0 r1136Part1
private theorem r1136S1536N1172 : Budget r1136Packed 1136 r1136Den 1536 1172 639 := @join r1136Packed 1136 r1136Den 1536 768 404 614 25 r1136Part2 r1136Part3
private theorem r1136S0N2708 : Budget r1136Packed 1136 r1136Den 0 2708 1021 := @join r1136Packed 1136 r1136Den 0 1536 1172 382 639 r1136S0N1536 r1136S1536N1172
theorem r1136 : (∑ j : Row, |coeff 1136 j|) ≤ 8/10^11 :=
  close_row 1136 (p:=r1136Packed) (d:=r1136Den) (b:=1021) r1136Bits r1136Scale (by decide) r1136S0N2708
#print axioms r1136
end HopfSpec.MixedReport.FrozenRows.RowBatch
