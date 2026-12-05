import Round2uBatch1825P0
import Round2uBatch1825P1
import Round2uBatch1825P2
import Round2uBatch1825P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1825S0N1536 : Budget r1825Packed 1825 r1825Den 0 1536 96 := @join r1825Packed 1825 r1825Den 0 768 768 48 48 r1825Part0 r1825Part1
private theorem r1825S1536N1172 : Budget r1825Packed 1825 r1825Den 1536 1172 764 := @join r1825Packed 1825 r1825Den 1536 768 404 739 25 r1825Part2 r1825Part3
private theorem r1825S0N2708 : Budget r1825Packed 1825 r1825Den 0 2708 860 := @join r1825Packed 1825 r1825Den 0 1536 1172 96 764 r1825S0N1536 r1825S1536N1172
theorem r1825 : (∑ j : Row, |coeff 1825 j|) ≤ 8/10^11 :=
  close_row 1825 (p:=r1825Packed) (d:=r1825Den) (b:=860) r1825Bits r1825Scale (by decide) r1825S0N2708
#print axioms r1825
end HopfSpec.MixedReport.FrozenRows.RowBatch
