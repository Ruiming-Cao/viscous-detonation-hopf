import Round2uBatch0155P0
import Round2uBatch0155P1
import Round2uBatch0155P2
import Round2uBatch0155P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0155S0N1536 : Budget r0155Packed 155 r0155Den 0 1536 1355 := @join r0155Packed 155 r0155Den 0 768 768 637 718 r0155Part0 r0155Part1
private theorem r0155S1536N1172 : Budget r0155Packed 155 r0155Den 1536 1172 798 := @join r0155Packed 155 r0155Den 1536 768 404 773 25 r0155Part2 r0155Part3
private theorem r0155S0N2708 : Budget r0155Packed 155 r0155Den 0 2708 2153 := @join r0155Packed 155 r0155Den 0 1536 1172 1355 798 r0155S0N1536 r0155S1536N1172
theorem r0155 : (∑ j : Row, |coeff 155 j|) ≤ 8/10^11 :=
  close_row 155 (p:=r0155Packed) (d:=r0155Den) (b:=2153) r0155Bits r0155Scale (by decide) r0155S0N2708
#print axioms r0155
end HopfSpec.MixedReport.FrozenRows.RowBatch
