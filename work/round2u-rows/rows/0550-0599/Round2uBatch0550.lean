import Round2uBatch0550P0
import Round2uBatch0550P1
import Round2uBatch0550P2
import Round2uBatch0550P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0550S0N1536 : Budget r0550Packed 550 r0550Den 0 1536 3119 := @join r0550Packed 550 r0550Den 0 768 768 705 2414 r0550Part0 r0550Part1
private theorem r0550S1536N1172 : Budget r0550Packed 550 r0550Den 1536 1172 2224 := @join r0550Packed 550 r0550Den 1536 768 404 2198 26 r0550Part2 r0550Part3
private theorem r0550S0N2708 : Budget r0550Packed 550 r0550Den 0 2708 5343 := @join r0550Packed 550 r0550Den 0 1536 1172 3119 2224 r0550S0N1536 r0550S1536N1172
theorem r0550 : (∑ j : Row, |coeff 550 j|) ≤ 8/10^11 :=
  close_row 550 (p:=r0550Packed) (d:=r0550Den) (b:=5343) r0550Bits r0550Scale (by decide) r0550S0N2708
#print axioms r0550
end HopfSpec.MixedReport.FrozenRows.RowBatch
