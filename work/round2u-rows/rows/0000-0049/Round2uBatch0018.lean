import Round2uBatch0018P0
import Round2uBatch0018P1
import Round2uBatch0018P2
import Round2uBatch0018P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0018S0N1536 : Budget r0018Packed 18 r0018Den 0 1536 4511 := @join r0018Packed 18 r0018Den 0 768 768 2248 2263 r0018Part0 r0018Part1
private theorem r0018S1536N1172 : Budget r0018Packed 18 r0018Den 1536 1172 2266 := @join r0018Packed 18 r0018Den 1536 768 404 2241 25 r0018Part2 r0018Part3
private theorem r0018S0N2708 : Budget r0018Packed 18 r0018Den 0 2708 6777 := @join r0018Packed 18 r0018Den 0 1536 1172 4511 2266 r0018S0N1536 r0018S1536N1172
theorem r0018 : (∑ j : Row, |coeff 18 j|) ≤ 8/10^11 :=
  close_row 18 (p:=r0018Packed) (d:=r0018Den) (b:=6777) r0018Bits r0018Scale (by decide) r0018S0N2708
#print axioms r0018
end HopfSpec.MixedReport.FrozenRows.RowBatch
