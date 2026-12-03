import Round2uBatch0601P0
import Round2uBatch0601P1
import Round2uBatch0601P2
import Round2uBatch0601P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0601S0N1536 : Budget r0601Packed 601 r0601Den 0 1536 1694 := @join r0601Packed 601 r0601Den 0 768 768 346 1348 r0601Part0 r0601Part1
private theorem r0601S1536N1172 : Budget r0601Packed 601 r0601Den 1536 1172 1325 := @join r0601Packed 601 r0601Den 1536 768 404 1300 25 r0601Part2 r0601Part3
private theorem r0601S0N2708 : Budget r0601Packed 601 r0601Den 0 2708 3019 := @join r0601Packed 601 r0601Den 0 1536 1172 1694 1325 r0601S0N1536 r0601S1536N1172
theorem r0601 : (∑ j : Row, |coeff 601 j|) ≤ 8/10^11 :=
  close_row 601 (p:=r0601Packed) (d:=r0601Den) (b:=3019) r0601Bits r0601Scale (by decide) r0601S0N2708
#print axioms r0601
end HopfSpec.MixedReport.FrozenRows.RowBatch
