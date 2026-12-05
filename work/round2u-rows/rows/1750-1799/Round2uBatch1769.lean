import Round2uBatch1769P0
import Round2uBatch1769P1
import Round2uBatch1769P2
import Round2uBatch1769P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1769S0N1536 : Budget r1769Packed 1769 r1769Den 0 1536 96 := @join r1769Packed 1769 r1769Den 0 768 768 48 48 r1769Part0 r1769Part1
private theorem r1769S1536N1172 : Budget r1769Packed 1769 r1769Den 1536 1172 970 := @join r1769Packed 1769 r1769Den 1536 768 404 945 25 r1769Part2 r1769Part3
private theorem r1769S0N2708 : Budget r1769Packed 1769 r1769Den 0 2708 1066 := @join r1769Packed 1769 r1769Den 0 1536 1172 96 970 r1769S0N1536 r1769S1536N1172
theorem r1769 : (∑ j : Row, |coeff 1769 j|) ≤ 8/10^11 :=
  close_row 1769 (p:=r1769Packed) (d:=r1769Den) (b:=1066) r1769Bits r1769Scale (by decide) r1769S0N2708
#print axioms r1769
end HopfSpec.MixedReport.FrozenRows.RowBatch
