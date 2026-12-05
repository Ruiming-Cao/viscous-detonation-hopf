import Round2uBatch1059P0
import Round2uBatch1059P1
import Round2uBatch1059P2
import Round2uBatch1059P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1059S0N1536 : Budget r1059Packed 1059 r1059Den 0 1536 572 := @join r1059Packed 1059 r1059Den 0 768 768 48 524 r1059Part0 r1059Part1
private theorem r1059S1536N1172 : Budget r1059Packed 1059 r1059Den 1536 1172 780 := @join r1059Packed 1059 r1059Den 1536 768 404 755 25 r1059Part2 r1059Part3
private theorem r1059S0N2708 : Budget r1059Packed 1059 r1059Den 0 2708 1352 := @join r1059Packed 1059 r1059Den 0 1536 1172 572 780 r1059S0N1536 r1059S1536N1172
theorem r1059 : (∑ j : Row, |coeff 1059 j|) ≤ 8/10^11 :=
  close_row 1059 (p:=r1059Packed) (d:=r1059Den) (b:=1352) r1059Bits r1059Scale (by decide) r1059S0N2708
#print axioms r1059
end HopfSpec.MixedReport.FrozenRows.RowBatch
