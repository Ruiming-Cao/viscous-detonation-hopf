import Round2uBatch0138P0
import Round2uBatch0138P1
import Round2uBatch0138P2
import Round2uBatch0138P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0138S0N1536 : Budget r0138Packed 138 r0138Den 0 1536 4229 := @join r0138Packed 138 r0138Den 0 768 768 1935 2294 r0138Part0 r0138Part1
private theorem r0138S1536N1172 : Budget r0138Packed 138 r0138Den 1536 1172 2275 := @join r0138Packed 138 r0138Den 1536 768 404 2250 25 r0138Part2 r0138Part3
private theorem r0138S0N2708 : Budget r0138Packed 138 r0138Den 0 2708 6504 := @join r0138Packed 138 r0138Den 0 1536 1172 4229 2275 r0138S0N1536 r0138S1536N1172
theorem r0138 : (∑ j : Row, |coeff 138 j|) ≤ 8/10^11 :=
  close_row 138 (p:=r0138Packed) (d:=r0138Den) (b:=6504) r0138Bits r0138Scale (by decide) r0138S0N2708
#print axioms r0138
end HopfSpec.MixedReport.FrozenRows.RowBatch
