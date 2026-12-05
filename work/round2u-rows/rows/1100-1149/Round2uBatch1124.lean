import Round2uBatch1124P0
import Round2uBatch1124P1
import Round2uBatch1124P2
import Round2uBatch1124P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1124S0N1536 : Budget r1124Packed 1124 r1124Den 0 1536 400 := @join r1124Packed 1124 r1124Den 0 768 768 48 352 r1124Part0 r1124Part1
private theorem r1124S1536N1172 : Budget r1124Packed 1124 r1124Den 1536 1172 609 := @join r1124Packed 1124 r1124Den 1536 768 404 584 25 r1124Part2 r1124Part3
private theorem r1124S0N2708 : Budget r1124Packed 1124 r1124Den 0 2708 1009 := @join r1124Packed 1124 r1124Den 0 1536 1172 400 609 r1124S0N1536 r1124S1536N1172
theorem r1124 : (∑ j : Row, |coeff 1124 j|) ≤ 8/10^11 :=
  close_row 1124 (p:=r1124Packed) (d:=r1124Den) (b:=1009) r1124Bits r1124Scale (by decide) r1124S0N2708
#print axioms r1124
end HopfSpec.MixedReport.FrozenRows.RowBatch
