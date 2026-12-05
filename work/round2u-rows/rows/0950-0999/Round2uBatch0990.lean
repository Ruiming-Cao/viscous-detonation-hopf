import Round2uBatch0990P0
import Round2uBatch0990P1
import Round2uBatch0990P2
import Round2uBatch0990P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0990S0N1536 : Budget r0990Packed 990 r0990Den 0 1536 1689 := @join r0990Packed 990 r0990Den 0 768 768 48 1641 r0990Part0 r0990Part1
private theorem r0990S1536N1172 : Budget r0990Packed 990 r0990Den 1536 1172 2344 := @join r0990Packed 990 r0990Den 1536 768 404 2318 26 r0990Part2 r0990Part3
private theorem r0990S0N2708 : Budget r0990Packed 990 r0990Den 0 2708 4033 := @join r0990Packed 990 r0990Den 0 1536 1172 1689 2344 r0990S0N1536 r0990S1536N1172
theorem r0990 : (∑ j : Row, |coeff 990 j|) ≤ 8/10^11 :=
  close_row 990 (p:=r0990Packed) (d:=r0990Den) (b:=4033) r0990Bits r0990Scale (by decide) r0990S0N2708
#print axioms r0990
end HopfSpec.MixedReport.FrozenRows.RowBatch
