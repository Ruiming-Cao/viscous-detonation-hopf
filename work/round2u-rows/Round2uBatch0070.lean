import Round2uBatch0070P0
import Round2uBatch0070P1
import Round2uBatch0070P2
import Round2uBatch0070P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0070S0N1536 : Budget r0070Packed 70 r0070Den 0 1536 4381 := @join r0070Packed 70 r0070Den 0 768 768 2135 2246 r0070Part0 r0070Part1
private theorem r0070S1536N1172 : Budget r0070Packed 70 r0070Den 1536 1172 2407 := @join r0070Packed 70 r0070Den 1536 768 404 2382 25 r0070Part2 r0070Part3
private theorem r0070S0N2708 : Budget r0070Packed 70 r0070Den 0 2708 6788 := @join r0070Packed 70 r0070Den 0 1536 1172 4381 2407 r0070S0N1536 r0070S1536N1172
theorem r0070 : (∑ j : Row, |coeff 70 j|) ≤ 8/10^11 :=
  close_row 70 (p:=r0070Packed) (d:=r0070Den) (b:=6788) r0070Bits r0070Scale (by decide) r0070S0N2708
#print axioms r0070
end HopfSpec.MixedReport.FrozenRows.RowBatch
