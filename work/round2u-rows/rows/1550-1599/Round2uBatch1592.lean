import Round2uBatch1592P0
import Round2uBatch1592P1
import Round2uBatch1592P2
import Round2uBatch1592P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1592S0N1536 : Budget r1592Packed 1592 r1592Den 0 1536 96 := @join r1592Packed 1592 r1592Den 0 768 768 48 48 r1592Part0 r1592Part1
private theorem r1592S1536N1172 : Budget r1592Packed 1592 r1592Den 1536 1172 570 := @join r1592Packed 1592 r1592Den 1536 768 404 545 25 r1592Part2 r1592Part3
private theorem r1592S0N2708 : Budget r1592Packed 1592 r1592Den 0 2708 666 := @join r1592Packed 1592 r1592Den 0 1536 1172 96 570 r1592S0N1536 r1592S1536N1172
theorem r1592 : (∑ j : Row, |coeff 1592 j|) ≤ 8/10^11 :=
  close_row 1592 (p:=r1592Packed) (d:=r1592Den) (b:=666) r1592Bits r1592Scale (by decide) r1592S0N2708
#print axioms r1592
end HopfSpec.MixedReport.FrozenRows.RowBatch
