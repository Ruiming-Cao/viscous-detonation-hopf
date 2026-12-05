import Round2uBatch1580P0
import Round2uBatch1580P1
import Round2uBatch1580P2
import Round2uBatch1580P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1580S0N1536 : Budget r1580Packed 1580 r1580Den 0 1536 96 := @join r1580Packed 1580 r1580Den 0 768 768 48 48 r1580Part0 r1580Part1
private theorem r1580S1536N1172 : Budget r1580Packed 1580 r1580Den 1536 1172 528 := @join r1580Packed 1580 r1580Den 1536 768 404 503 25 r1580Part2 r1580Part3
private theorem r1580S0N2708 : Budget r1580Packed 1580 r1580Den 0 2708 624 := @join r1580Packed 1580 r1580Den 0 1536 1172 96 528 r1580S0N1536 r1580S1536N1172
theorem r1580 : (∑ j : Row, |coeff 1580 j|) ≤ 8/10^11 :=
  close_row 1580 (p:=r1580Packed) (d:=r1580Den) (b:=624) r1580Bits r1580Scale (by decide) r1580S0N2708
#print axioms r1580
end HopfSpec.MixedReport.FrozenRows.RowBatch
