import Round2uBatch0899P0
import Round2uBatch0899P1
import Round2uBatch0899P2
import Round2uBatch0899P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0899S0N1536 : Budget r0899Packed 899 r0899Den 0 1536 720 := @join r0899Packed 899 r0899Den 0 768 768 48 672 r0899Part0 r0899Part1
private theorem r0899S1536N1172 : Budget r0899Packed 899 r0899Den 1536 1172 803 := @join r0899Packed 899 r0899Den 1536 768 404 778 25 r0899Part2 r0899Part3
private theorem r0899S0N2708 : Budget r0899Packed 899 r0899Den 0 2708 1523 := @join r0899Packed 899 r0899Den 0 1536 1172 720 803 r0899S0N1536 r0899S1536N1172
theorem r0899 : (∑ j : Row, |coeff 899 j|) ≤ 8/10^11 :=
  close_row 899 (p:=r0899Packed) (d:=r0899Den) (b:=1523) r0899Bits r0899Scale (by decide) r0899S0N2708
#print axioms r0899
end HopfSpec.MixedReport.FrozenRows.RowBatch
