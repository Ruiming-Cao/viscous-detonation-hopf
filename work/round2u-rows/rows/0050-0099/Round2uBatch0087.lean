import Round2uBatch0087P0
import Round2uBatch0087P1
import Round2uBatch0087P2
import Round2uBatch0087P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0087S0N1536 : Budget r0087Packed 87 r0087Den 0 1536 1433 := @join r0087Packed 87 r0087Den 0 768 768 689 744 r0087Part0 r0087Part1
private theorem r0087S1536N1172 : Budget r0087Packed 87 r0087Den 1536 1172 826 := @join r0087Packed 87 r0087Den 1536 768 404 801 25 r0087Part2 r0087Part3
private theorem r0087S0N2708 : Budget r0087Packed 87 r0087Den 0 2708 2259 := @join r0087Packed 87 r0087Den 0 1536 1172 1433 826 r0087S0N1536 r0087S1536N1172
theorem r0087 : (∑ j : Row, |coeff 87 j|) ≤ 8/10^11 :=
  close_row 87 (p:=r0087Packed) (d:=r0087Den) (b:=2259) r0087Bits r0087Scale (by decide) r0087S0N2708
#print axioms r0087
end HopfSpec.MixedReport.FrozenRows.RowBatch
