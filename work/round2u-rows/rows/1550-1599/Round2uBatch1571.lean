import Round2uBatch1571P0
import Round2uBatch1571P1
import Round2uBatch1571P2
import Round2uBatch1571P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1571S0N1536 : Budget r1571Packed 1571 r1571Den 0 1536 96 := @join r1571Packed 1571 r1571Den 0 768 768 48 48 r1571Part0 r1571Part1
private theorem r1571S1536N1172 : Budget r1571Packed 1571 r1571Den 1536 1172 797 := @join r1571Packed 1571 r1571Den 1536 768 404 772 25 r1571Part2 r1571Part3
private theorem r1571S0N2708 : Budget r1571Packed 1571 r1571Den 0 2708 893 := @join r1571Packed 1571 r1571Den 0 1536 1172 96 797 r1571S0N1536 r1571S1536N1172
theorem r1571 : (∑ j : Row, |coeff 1571 j|) ≤ 8/10^11 :=
  close_row 1571 (p:=r1571Packed) (d:=r1571Den) (b:=893) r1571Bits r1571Scale (by decide) r1571S0N2708
#print axioms r1571
end HopfSpec.MixedReport.FrozenRows.RowBatch
