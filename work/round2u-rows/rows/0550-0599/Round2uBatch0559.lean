import Round2uBatch0559P0
import Round2uBatch0559P1
import Round2uBatch0559P2
import Round2uBatch0559P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0559S0N1536 : Budget r0559Packed 559 r0559Den 0 1536 1011 := @join r0559Packed 559 r0559Den 0 768 768 275 736 r0559Part0 r0559Part1
private theorem r0559S1536N1172 : Budget r0559Packed 559 r0559Den 1536 1172 756 := @join r0559Packed 559 r0559Den 1536 768 404 731 25 r0559Part2 r0559Part3
private theorem r0559S0N2708 : Budget r0559Packed 559 r0559Den 0 2708 1767 := @join r0559Packed 559 r0559Den 0 1536 1172 1011 756 r0559S0N1536 r0559S1536N1172
theorem r0559 : (∑ j : Row, |coeff 559 j|) ≤ 8/10^11 :=
  close_row 559 (p:=r0559Packed) (d:=r0559Den) (b:=1767) r0559Bits r0559Scale (by decide) r0559S0N2708
#print axioms r0559
end HopfSpec.MixedReport.FrozenRows.RowBatch
