import Round2uBatch1690P0
import Round2uBatch1690P1
import Round2uBatch1690P2
import Round2uBatch1690P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1690S0N1536 : Budget r1690Packed 1690 r1690Den 0 1536 96 := @join r1690Packed 1690 r1690Den 0 768 768 48 48 r1690Part0 r1690Part1
private theorem r1690S1536N1172 : Budget r1690Packed 1690 r1690Den 1536 1172 1961 := @join r1690Packed 1690 r1690Den 1536 768 404 1936 25 r1690Part2 r1690Part3
private theorem r1690S0N2708 : Budget r1690Packed 1690 r1690Den 0 2708 2057 := @join r1690Packed 1690 r1690Den 0 1536 1172 96 1961 r1690S0N1536 r1690S1536N1172
theorem r1690 : (∑ j : Row, |coeff 1690 j|) ≤ 8/10^11 :=
  close_row 1690 (p:=r1690Packed) (d:=r1690Den) (b:=2057) r1690Bits r1690Scale (by decide) r1690S0N2708
#print axioms r1690
end HopfSpec.MixedReport.FrozenRows.RowBatch
