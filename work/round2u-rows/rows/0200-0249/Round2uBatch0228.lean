import Round2uBatch0228P0
import Round2uBatch0228P1
import Round2uBatch0228P2
import Round2uBatch0228P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0228S0N1536 : Budget r0228Packed 228 r0228Den 0 1536 984 := @join r0228Packed 228 r0228Den 0 768 768 399 585 r0228Part0 r0228Part1
private theorem r0228S1536N1172 : Budget r0228Packed 228 r0228Den 1536 1172 603 := @join r0228Packed 228 r0228Den 1536 768 404 578 25 r0228Part2 r0228Part3
private theorem r0228S0N2708 : Budget r0228Packed 228 r0228Den 0 2708 1587 := @join r0228Packed 228 r0228Den 0 1536 1172 984 603 r0228S0N1536 r0228S1536N1172
theorem r0228 : (∑ j : Row, |coeff 228 j|) ≤ 8/10^11 :=
  close_row 228 (p:=r0228Packed) (d:=r0228Den) (b:=1587) r0228Bits r0228Scale (by decide) r0228S0N2708
#print axioms r0228
end HopfSpec.MixedReport.FrozenRows.RowBatch
