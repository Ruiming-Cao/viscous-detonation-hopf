import Round2uBatch2452P0
import Round2uBatch2452P1
import Round2uBatch2452P2
import Round2uBatch2452P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2452S0N1536 : Budget r2452Packed 2452 r2452Den 0 1536 96 := @join r2452Packed 2452 r2452Den 0 768 768 48 48 r2452Part0 r2452Part1
private theorem r2452S1536N1172 : Budget r2452Packed 2452 r2452Den 1536 1172 1078 := @join r2452Packed 2452 r2452Den 1536 768 404 48 1030 r2452Part2 r2452Part3
private theorem r2452S0N2708 : Budget r2452Packed 2452 r2452Den 0 2708 1174 := @join r2452Packed 2452 r2452Den 0 1536 1172 96 1078 r2452S0N1536 r2452S1536N1172
theorem r2452 : (∑ j : Row, |coeff 2452 j|) ≤ 8/10^11 :=
  close_row 2452 (p:=r2452Packed) (d:=r2452Den) (b:=1174) r2452Bits r2452Scale (by decide) r2452S0N2708
#print axioms r2452
end HopfSpec.MixedReport.FrozenRows.RowBatch
