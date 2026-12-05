import Round2uBatch1713P0
import Round2uBatch1713P1
import Round2uBatch1713P2
import Round2uBatch1713P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1713S0N1536 : Budget r1713Packed 1713 r1713Den 0 1536 96 := @join r1713Packed 1713 r1713Den 0 768 768 48 48 r1713Part0 r1713Part1
private theorem r1713S1536N1172 : Budget r1713Packed 1713 r1713Den 1536 1172 1043 := @join r1713Packed 1713 r1713Den 1536 768 404 1018 25 r1713Part2 r1713Part3
private theorem r1713S0N2708 : Budget r1713Packed 1713 r1713Den 0 2708 1139 := @join r1713Packed 1713 r1713Den 0 1536 1172 96 1043 r1713S0N1536 r1713S1536N1172
theorem r1713 : (∑ j : Row, |coeff 1713 j|) ≤ 8/10^11 :=
  close_row 1713 (p:=r1713Packed) (d:=r1713Den) (b:=1139) r1713Bits r1713Scale (by decide) r1713S0N2708
#print axioms r1713
end HopfSpec.MixedReport.FrozenRows.RowBatch
