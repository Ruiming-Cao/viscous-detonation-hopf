import Round2uBatch1542P0
import Round2uBatch1542P1
import Round2uBatch1542P2
import Round2uBatch1542P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1542S0N1536 : Budget r1542Packed 1542 r1542Den 0 1536 108 := @join r1542Packed 1542 r1542Den 0 768 768 48 60 r1542Part0 r1542Part1
private theorem r1542S1536N1172 : Budget r1542Packed 1542 r1542Den 1536 1172 2162 := @join r1542Packed 1542 r1542Den 1536 768 404 2137 25 r1542Part2 r1542Part3
private theorem r1542S0N2708 : Budget r1542Packed 1542 r1542Den 0 2708 2270 := @join r1542Packed 1542 r1542Den 0 1536 1172 108 2162 r1542S0N1536 r1542S1536N1172
theorem r1542 : (∑ j : Row, |coeff 1542 j|) ≤ 8/10^11 :=
  close_row 1542 (p:=r1542Packed) (d:=r1542Den) (b:=2270) r1542Bits r1542Scale (by decide) r1542S0N2708
#print axioms r1542
end HopfSpec.MixedReport.FrozenRows.RowBatch
