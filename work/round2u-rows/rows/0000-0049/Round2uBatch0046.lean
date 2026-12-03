import Round2uBatch0046P0
import Round2uBatch0046P1
import Round2uBatch0046P2
import Round2uBatch0046P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0046S0N1536 : Budget r0046Packed 46 r0046Den 0 1536 4403 := @join r0046Packed 46 r0046Den 0 768 768 2190 2213 r0046Part0 r0046Part1
private theorem r0046S1536N1172 : Budget r0046Packed 46 r0046Den 1536 1172 2330 := @join r0046Packed 46 r0046Den 1536 768 404 2305 25 r0046Part2 r0046Part3
private theorem r0046S0N2708 : Budget r0046Packed 46 r0046Den 0 2708 6733 := @join r0046Packed 46 r0046Den 0 1536 1172 4403 2330 r0046S0N1536 r0046S1536N1172
theorem r0046 : (∑ j : Row, |coeff 46 j|) ≤ 8/10^11 :=
  close_row 46 (p:=r0046Packed) (d:=r0046Den) (b:=6733) r0046Bits r0046Scale (by decide) r0046S0N2708
#print axioms r0046
end HopfSpec.MixedReport.FrozenRows.RowBatch
