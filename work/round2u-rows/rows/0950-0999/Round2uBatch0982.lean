import Round2uBatch0982P0
import Round2uBatch0982P1
import Round2uBatch0982P2
import Round2uBatch0982P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0982S0N1536 : Budget r0982Packed 982 r0982Den 0 1536 1768 := @join r0982Packed 982 r0982Den 0 768 768 48 1720 r0982Part0 r0982Part1
private theorem r0982S1536N1172 : Budget r0982Packed 982 r0982Den 1536 1172 2348 := @join r0982Packed 982 r0982Den 1536 768 404 2323 25 r0982Part2 r0982Part3
private theorem r0982S0N2708 : Budget r0982Packed 982 r0982Den 0 2708 4116 := @join r0982Packed 982 r0982Den 0 1536 1172 1768 2348 r0982S0N1536 r0982S1536N1172
theorem r0982 : (∑ j : Row, |coeff 982 j|) ≤ 8/10^11 :=
  close_row 982 (p:=r0982Packed) (d:=r0982Den) (b:=4116) r0982Bits r0982Scale (by decide) r0982S0N2708
#print axioms r0982
end HopfSpec.MixedReport.FrozenRows.RowBatch
