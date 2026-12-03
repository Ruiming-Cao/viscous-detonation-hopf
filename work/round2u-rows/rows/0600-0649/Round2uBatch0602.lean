import Round2uBatch0602P0
import Round2uBatch0602P1
import Round2uBatch0602P2
import Round2uBatch0602P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0602S0N1536 : Budget r0602Packed 602 r0602Den 0 1536 2898 := @join r0602Packed 602 r0602Den 0 768 768 563 2335 r0602Part0 r0602Part1
private theorem r0602S1536N1172 : Budget r0602Packed 602 r0602Den 1536 1172 2399 := @join r0602Packed 602 r0602Den 1536 768 404 2373 26 r0602Part2 r0602Part3
private theorem r0602S0N2708 : Budget r0602Packed 602 r0602Den 0 2708 5297 := @join r0602Packed 602 r0602Den 0 1536 1172 2898 2399 r0602S0N1536 r0602S1536N1172
theorem r0602 : (∑ j : Row, |coeff 602 j|) ≤ 8/10^11 :=
  close_row 602 (p:=r0602Packed) (d:=r0602Den) (b:=5297) r0602Bits r0602Scale (by decide) r0602S0N2708
#print axioms r0602
end HopfSpec.MixedReport.FrozenRows.RowBatch
