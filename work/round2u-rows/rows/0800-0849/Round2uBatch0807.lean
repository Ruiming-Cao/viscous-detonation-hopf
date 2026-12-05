import Round2uBatch0807P0
import Round2uBatch0807P1
import Round2uBatch0807P2
import Round2uBatch0807P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0807S0N1536 : Budget r0807Packed 807 r0807Den 0 1536 793 := @join r0807Packed 807 r0807Den 0 768 768 48 745 r0807Part0 r0807Part1
private theorem r0807S1536N1172 : Budget r0807Packed 807 r0807Den 1536 1172 784 := @join r0807Packed 807 r0807Den 1536 768 404 759 25 r0807Part2 r0807Part3
private theorem r0807S0N2708 : Budget r0807Packed 807 r0807Den 0 2708 1577 := @join r0807Packed 807 r0807Den 0 1536 1172 793 784 r0807S0N1536 r0807S1536N1172
theorem r0807 : (∑ j : Row, |coeff 807 j|) ≤ 8/10^11 :=
  close_row 807 (p:=r0807Packed) (d:=r0807Den) (b:=1577) r0807Bits r0807Scale (by decide) r0807S0N2708
#print axioms r0807
end HopfSpec.MixedReport.FrozenRows.RowBatch
