import Round2uBatch0898P0
import Round2uBatch0898P1
import Round2uBatch0898P2
import Round2uBatch0898P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0898S0N1536 : Budget r0898Packed 898 r0898Den 0 1536 2093 := @join r0898Packed 898 r0898Den 0 768 768 48 2045 r0898Part0 r0898Part1
private theorem r0898S1536N1172 : Budget r0898Packed 898 r0898Den 1536 1172 2225 := @join r0898Packed 898 r0898Den 1536 768 404 2200 25 r0898Part2 r0898Part3
private theorem r0898S0N2708 : Budget r0898Packed 898 r0898Den 0 2708 4318 := @join r0898Packed 898 r0898Den 0 1536 1172 2093 2225 r0898S0N1536 r0898S1536N1172
theorem r0898 : (∑ j : Row, |coeff 898 j|) ≤ 8/10^11 :=
  close_row 898 (p:=r0898Packed) (d:=r0898Den) (b:=4318) r0898Bits r0898Scale (by decide) r0898S0N2708
#print axioms r0898
end HopfSpec.MixedReport.FrozenRows.RowBatch
