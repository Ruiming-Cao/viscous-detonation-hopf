import Round2uBatch1599P0
import Round2uBatch1599P1
import Round2uBatch1599P2
import Round2uBatch1599P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1599S0N1536 : Budget r1599Packed 1599 r1599Den 0 1536 96 := @join r1599Packed 1599 r1599Den 0 768 768 48 48 r1599Part0 r1599Part1
private theorem r1599S1536N1172 : Budget r1599Packed 1599 r1599Den 1536 1172 785 := @join r1599Packed 1599 r1599Den 1536 768 404 760 25 r1599Part2 r1599Part3
private theorem r1599S0N2708 : Budget r1599Packed 1599 r1599Den 0 2708 881 := @join r1599Packed 1599 r1599Den 0 1536 1172 96 785 r1599S0N1536 r1599S1536N1172
theorem r1599 : (∑ j : Row, |coeff 1599 j|) ≤ 8/10^11 :=
  close_row 1599 (p:=r1599Packed) (d:=r1599Den) (b:=881) r1599Bits r1599Scale (by decide) r1599S0N2708
#print axioms r1599
end HopfSpec.MixedReport.FrozenRows.RowBatch
