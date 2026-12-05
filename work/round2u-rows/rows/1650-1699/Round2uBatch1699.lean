import Round2uBatch1699P0
import Round2uBatch1699P1
import Round2uBatch1699P2
import Round2uBatch1699P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1699S0N1536 : Budget r1699Packed 1699 r1699Den 0 1536 96 := @join r1699Packed 1699 r1699Den 0 768 768 48 48 r1699Part0 r1699Part1
private theorem r1699S1536N1172 : Budget r1699Packed 1699 r1699Den 1536 1172 595 := @join r1699Packed 1699 r1699Den 1536 768 404 570 25 r1699Part2 r1699Part3
private theorem r1699S0N2708 : Budget r1699Packed 1699 r1699Den 0 2708 691 := @join r1699Packed 1699 r1699Den 0 1536 1172 96 595 r1699S0N1536 r1699S1536N1172
theorem r1699 : (∑ j : Row, |coeff 1699 j|) ≤ 8/10^11 :=
  close_row 1699 (p:=r1699Packed) (d:=r1699Den) (b:=691) r1699Bits r1699Scale (by decide) r1699S0N2708
#print axioms r1699
end HopfSpec.MixedReport.FrozenRows.RowBatch
