import Round2uBatch0785P0
import Round2uBatch0785P1
import Round2uBatch0785P2
import Round2uBatch0785P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0785S0N1536 : Budget r0785Packed 785 r0785Den 0 1536 1437 := @join r0785Packed 785 r0785Den 0 768 768 48 1389 r0785Part0 r0785Part1
private theorem r0785S1536N1172 : Budget r0785Packed 785 r0785Den 1536 1172 1449 := @join r0785Packed 785 r0785Den 1536 768 404 1424 25 r0785Part2 r0785Part3
private theorem r0785S0N2708 : Budget r0785Packed 785 r0785Den 0 2708 2886 := @join r0785Packed 785 r0785Den 0 1536 1172 1437 1449 r0785S0N1536 r0785S1536N1172
theorem r0785 : (∑ j : Row, |coeff 785 j|) ≤ 8/10^11 :=
  close_row 785 (p:=r0785Packed) (d:=r0785Den) (b:=2886) r0785Bits r0785Scale (by decide) r0785S0N2708
#print axioms r0785
end HopfSpec.MixedReport.FrozenRows.RowBatch
