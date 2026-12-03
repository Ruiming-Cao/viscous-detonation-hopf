import Round2uBatch0303P0
import Round2uBatch0303P1
import Round2uBatch0303P2
import Round2uBatch0303P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0303S0N1536 : Budget r0303Packed 303 r0303Den 0 1536 1297 := @join r0303Packed 303 r0303Den 0 768 768 511 786 r0303Part0 r0303Part1
private theorem r0303S1536N1172 : Budget r0303Packed 303 r0303Den 1536 1172 780 := @join r0303Packed 303 r0303Den 1536 768 404 755 25 r0303Part2 r0303Part3
private theorem r0303S0N2708 : Budget r0303Packed 303 r0303Den 0 2708 2077 := @join r0303Packed 303 r0303Den 0 1536 1172 1297 780 r0303S0N1536 r0303S1536N1172
theorem r0303 : (∑ j : Row, |coeff 303 j|) ≤ 8/10^11 :=
  close_row 303 (p:=r0303Packed) (d:=r0303Den) (b:=2077) r0303Bits r0303Scale (by decide) r0303S0N2708
#print axioms r0303
end HopfSpec.MixedReport.FrozenRows.RowBatch
