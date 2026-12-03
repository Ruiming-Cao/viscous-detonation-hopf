import Round2uBatch0034P0
import Round2uBatch0034P1
import Round2uBatch0034P2
import Round2uBatch0034P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0034S0N1536 : Budget r0034Packed 34 r0034Den 0 1536 4458 := @join r0034Packed 34 r0034Den 0 768 768 2224 2234 r0034Part0 r0034Part1
private theorem r0034S1536N1172 : Budget r0034Packed 34 r0034Den 1536 1172 2385 := @join r0034Packed 34 r0034Den 1536 768 404 2360 25 r0034Part2 r0034Part3
private theorem r0034S0N2708 : Budget r0034Packed 34 r0034Den 0 2708 6843 := @join r0034Packed 34 r0034Den 0 1536 1172 4458 2385 r0034S0N1536 r0034S1536N1172
theorem r0034 : (∑ j : Row, |coeff 34 j|) ≤ 8/10^11 :=
  close_row 34 (p:=r0034Packed) (d:=r0034Den) (b:=6843) r0034Bits r0034Scale (by decide) r0034S0N2708
#print axioms r0034
end HopfSpec.MixedReport.FrozenRows.RowBatch
