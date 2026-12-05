import Round2uBatch1399P0
import Round2uBatch1399P1
import Round2uBatch1399P2
import Round2uBatch1399P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1399S0N1536 : Budget r1399Packed 1399 r1399Den 0 1536 314 := @join r1399Packed 1399 r1399Den 0 768 768 48 266 r1399Part0 r1399Part1
private theorem r1399S1536N1172 : Budget r1399Packed 1399 r1399Den 1536 1172 773 := @join r1399Packed 1399 r1399Den 1536 768 404 748 25 r1399Part2 r1399Part3
private theorem r1399S0N2708 : Budget r1399Packed 1399 r1399Den 0 2708 1087 := @join r1399Packed 1399 r1399Den 0 1536 1172 314 773 r1399S0N1536 r1399S1536N1172
theorem r1399 : (∑ j : Row, |coeff 1399 j|) ≤ 8/10^11 :=
  close_row 1399 (p:=r1399Packed) (d:=r1399Den) (b:=1087) r1399Bits r1399Scale (by decide) r1399S0N2708
#print axioms r1399
end HopfSpec.MixedReport.FrozenRows.RowBatch
