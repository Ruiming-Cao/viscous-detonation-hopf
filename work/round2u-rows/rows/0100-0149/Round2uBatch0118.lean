import Round2uBatch0118P0
import Round2uBatch0118P1
import Round2uBatch0118P2
import Round2uBatch0118P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0118S0N1536 : Budget r0118Packed 118 r0118Den 0 1536 4247 := @join r0118Packed 118 r0118Den 0 768 768 1977 2270 r0118Part0 r0118Part1
private theorem r0118S1536N1172 : Budget r0118Packed 118 r0118Den 1536 1172 2452 := @join r0118Packed 118 r0118Den 1536 768 404 2427 25 r0118Part2 r0118Part3
private theorem r0118S0N2708 : Budget r0118Packed 118 r0118Den 0 2708 6699 := @join r0118Packed 118 r0118Den 0 1536 1172 4247 2452 r0118S0N1536 r0118S1536N1172
theorem r0118 : (∑ j : Row, |coeff 118 j|) ≤ 8/10^11 :=
  close_row 118 (p:=r0118Packed) (d:=r0118Den) (b:=6699) r0118Bits r0118Scale (by decide) r0118S0N2708
#print axioms r0118
end HopfSpec.MixedReport.FrozenRows.RowBatch
