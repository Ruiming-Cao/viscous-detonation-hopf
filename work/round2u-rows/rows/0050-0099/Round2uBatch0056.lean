import Round2uBatch0056P0
import Round2uBatch0056P1
import Round2uBatch0056P2
import Round2uBatch0056P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0056S0N1536 : Budget r0056Packed 56 r0056Den 0 1536 1111 := @join r0056Packed 56 r0056Den 0 768 768 511 600 r0056Part0 r0056Part1
private theorem r0056S1536N1172 : Budget r0056Packed 56 r0056Den 1536 1172 613 := @join r0056Packed 56 r0056Den 1536 768 404 588 25 r0056Part2 r0056Part3
private theorem r0056S0N2708 : Budget r0056Packed 56 r0056Den 0 2708 1724 := @join r0056Packed 56 r0056Den 0 1536 1172 1111 613 r0056S0N1536 r0056S1536N1172
theorem r0056 : (∑ j : Row, |coeff 56 j|) ≤ 8/10^11 :=
  close_row 56 (p:=r0056Packed) (d:=r0056Den) (b:=1724) r0056Bits r0056Scale (by decide) r0056S0N2708
#print axioms r0056
end HopfSpec.MixedReport.FrozenRows.RowBatch
