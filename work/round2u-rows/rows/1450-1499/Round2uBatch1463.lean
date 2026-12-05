import Round2uBatch1463P0
import Round2uBatch1463P1
import Round2uBatch1463P2
import Round2uBatch1463P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1463S0N1536 : Budget r1463Packed 1463 r1463Den 0 1536 215 := @join r1463Packed 1463 r1463Den 0 768 768 48 167 r1463Part0 r1463Part1
private theorem r1463S1536N1172 : Budget r1463Packed 1463 r1463Den 1536 1172 798 := @join r1463Packed 1463 r1463Den 1536 768 404 773 25 r1463Part2 r1463Part3
private theorem r1463S0N2708 : Budget r1463Packed 1463 r1463Den 0 2708 1013 := @join r1463Packed 1463 r1463Den 0 1536 1172 215 798 r1463S0N1536 r1463S1536N1172
theorem r1463 : (∑ j : Row, |coeff 1463 j|) ≤ 8/10^11 :=
  close_row 1463 (p:=r1463Packed) (d:=r1463Den) (b:=1013) r1463Bits r1463Scale (by decide) r1463S0N2708
#print axioms r1463
end HopfSpec.MixedReport.FrozenRows.RowBatch
