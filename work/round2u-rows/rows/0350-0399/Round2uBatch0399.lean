import Round2uBatch0399P0
import Round2uBatch0399P1
import Round2uBatch0399P2
import Round2uBatch0399P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0399S0N1536 : Budget r0399Packed 399 r0399Den 0 1536 1162 := @join r0399Packed 399 r0399Den 0 768 768 420 742 r0399Part0 r0399Part1
private theorem r0399S1536N1172 : Budget r0399Packed 399 r0399Den 1536 1172 766 := @join r0399Packed 399 r0399Den 1536 768 404 741 25 r0399Part2 r0399Part3
private theorem r0399S0N2708 : Budget r0399Packed 399 r0399Den 0 2708 1928 := @join r0399Packed 399 r0399Den 0 1536 1172 1162 766 r0399S0N1536 r0399S1536N1172
theorem r0399 : (∑ j : Row, |coeff 399 j|) ≤ 8/10^11 :=
  close_row 399 (p:=r0399Packed) (d:=r0399Den) (b:=1928) r0399Bits r0399Scale (by decide) r0399S0N2708
#print axioms r0399
end HopfSpec.MixedReport.FrozenRows.RowBatch
