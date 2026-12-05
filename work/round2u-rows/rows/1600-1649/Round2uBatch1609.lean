import Round2uBatch1609P0
import Round2uBatch1609P1
import Round2uBatch1609P2
import Round2uBatch1609P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1609S0N1536 : Budget r1609Packed 1609 r1609Den 0 1536 96 := @join r1609Packed 1609 r1609Den 0 768 768 48 48 r1609Part0 r1609Part1
private theorem r1609S1536N1172 : Budget r1609Packed 1609 r1609Den 1536 1172 1176 := @join r1609Packed 1609 r1609Den 1536 768 404 1151 25 r1609Part2 r1609Part3
private theorem r1609S0N2708 : Budget r1609Packed 1609 r1609Den 0 2708 1272 := @join r1609Packed 1609 r1609Den 0 1536 1172 96 1176 r1609S0N1536 r1609S1536N1172
theorem r1609 : (∑ j : Row, |coeff 1609 j|) ≤ 8/10^11 :=
  close_row 1609 (p:=r1609Packed) (d:=r1609Den) (b:=1272) r1609Bits r1609Scale (by decide) r1609S0N2708
#print axioms r1609
end HopfSpec.MixedReport.FrozenRows.RowBatch
