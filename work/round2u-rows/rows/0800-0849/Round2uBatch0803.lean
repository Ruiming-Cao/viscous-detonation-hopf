import Round2uBatch0803P0
import Round2uBatch0803P1
import Round2uBatch0803P2
import Round2uBatch0803P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0803S0N1536 : Budget r0803Packed 803 r0803Den 0 1536 823 := @join r0803Packed 803 r0803Den 0 768 768 48 775 r0803Part0 r0803Part1
private theorem r0803S1536N1172 : Budget r0803Packed 803 r0803Den 1536 1172 784 := @join r0803Packed 803 r0803Den 1536 768 404 759 25 r0803Part2 r0803Part3
private theorem r0803S0N2708 : Budget r0803Packed 803 r0803Den 0 2708 1607 := @join r0803Packed 803 r0803Den 0 1536 1172 823 784 r0803S0N1536 r0803S1536N1172
theorem r0803 : (∑ j : Row, |coeff 803 j|) ≤ 8/10^11 :=
  close_row 803 (p:=r0803Packed) (d:=r0803Den) (b:=1607) r0803Bits r0803Scale (by decide) r0803S0N2708
#print axioms r0803
end HopfSpec.MixedReport.FrozenRows.RowBatch
