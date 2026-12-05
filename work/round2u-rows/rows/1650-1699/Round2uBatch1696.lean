import Round2uBatch1696P0
import Round2uBatch1696P1
import Round2uBatch1696P2
import Round2uBatch1696P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1696S0N1536 : Budget r1696Packed 1696 r1696Den 0 1536 96 := @join r1696Packed 1696 r1696Den 0 768 768 48 48 r1696Part0 r1696Part1
private theorem r1696S1536N1172 : Budget r1696Packed 1696 r1696Den 1536 1172 447 := @join r1696Packed 1696 r1696Den 1536 768 404 422 25 r1696Part2 r1696Part3
private theorem r1696S0N2708 : Budget r1696Packed 1696 r1696Den 0 2708 543 := @join r1696Packed 1696 r1696Den 0 1536 1172 96 447 r1696S0N1536 r1696S1536N1172
theorem r1696 : (∑ j : Row, |coeff 1696 j|) ≤ 8/10^11 :=
  close_row 1696 (p:=r1696Packed) (d:=r1696Den) (b:=543) r1696Bits r1696Scale (by decide) r1696S0N2708
#print axioms r1696
end HopfSpec.MixedReport.FrozenRows.RowBatch
