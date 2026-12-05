import Round2uBatch1189P0
import Round2uBatch1189P1
import Round2uBatch1189P2
import Round2uBatch1189P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1189S0N1536 : Budget r1189Packed 1189 r1189Den 0 1536 803 := @join r1189Packed 1189 r1189Den 0 768 768 48 755 r1189Part0 r1189Part1
private theorem r1189S1536N1172 : Budget r1189Packed 1189 r1189Den 1536 1172 1350 := @join r1189Packed 1189 r1189Den 1536 768 404 1325 25 r1189Part2 r1189Part3
private theorem r1189S0N2708 : Budget r1189Packed 1189 r1189Den 0 2708 2153 := @join r1189Packed 1189 r1189Den 0 1536 1172 803 1350 r1189S0N1536 r1189S1536N1172
theorem r1189 : (∑ j : Row, |coeff 1189 j|) ≤ 8/10^11 :=
  close_row 1189 (p:=r1189Packed) (d:=r1189Den) (b:=2153) r1189Bits r1189Scale (by decide) r1189S0N2708
#print axioms r1189
end HopfSpec.MixedReport.FrozenRows.RowBatch
