import Round2uBatch0578P0
import Round2uBatch0578P1
import Round2uBatch0578P2
import Round2uBatch0578P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0578S0N1536 : Budget r0578Packed 578 r0578Den 0 1536 3099 := @join r0578Packed 578 r0578Den 0 768 768 626 2473 r0578Part0 r0578Part1
private theorem r0578S1536N1172 : Budget r0578Packed 578 r0578Den 1536 1172 2272 := @join r0578Packed 578 r0578Den 1536 768 404 2247 25 r0578Part2 r0578Part3
private theorem r0578S0N2708 : Budget r0578Packed 578 r0578Den 0 2708 5371 := @join r0578Packed 578 r0578Den 0 1536 1172 3099 2272 r0578S0N1536 r0578S1536N1172
theorem r0578 : (∑ j : Row, |coeff 578 j|) ≤ 8/10^11 :=
  close_row 578 (p:=r0578Packed) (d:=r0578Den) (b:=5371) r0578Bits r0578Scale (by decide) r0578S0N2708
#print axioms r0578
end HopfSpec.MixedReport.FrozenRows.RowBatch
