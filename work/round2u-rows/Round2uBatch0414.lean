import Round2uBatch0414P0
import Round2uBatch0414P1
import Round2uBatch0414P2
import Round2uBatch0414P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0414S0N1536 : Budget r0414Packed 414 r0414Den 0 1536 3478 := @join r0414Packed 414 r0414Den 0 768 768 1114 2364 r0414Part0 r0414Part1
private theorem r0414S1536N1172 : Budget r0414Packed 414 r0414Den 1536 1172 2259 := @join r0414Packed 414 r0414Den 1536 768 404 2233 26 r0414Part2 r0414Part3
private theorem r0414S0N2708 : Budget r0414Packed 414 r0414Den 0 2708 5737 := @join r0414Packed 414 r0414Den 0 1536 1172 3478 2259 r0414S0N1536 r0414S1536N1172
theorem r0414 : (∑ j : Row, |coeff 414 j|) ≤ 8/10^11 :=
  close_row 414 (p:=r0414Packed) (d:=r0414Den) (b:=5737) r0414Bits r0414Scale (by decide) r0414S0N2708
#print axioms r0414
end HopfSpec.MixedReport.FrozenRows.RowBatch
