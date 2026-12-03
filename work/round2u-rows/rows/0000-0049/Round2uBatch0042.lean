import Round2uBatch0042P0
import Round2uBatch0042P1
import Round2uBatch0042P2
import Round2uBatch0042P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0042S0N1536 : Budget r0042Packed 42 r0042Den 0 1536 4454 := @join r0042Packed 42 r0042Den 0 768 768 2195 2259 r0042Part0 r0042Part1
private theorem r0042S1536N1172 : Budget r0042Packed 42 r0042Den 1536 1172 2293 := @join r0042Packed 42 r0042Den 1536 768 404 2268 25 r0042Part2 r0042Part3
private theorem r0042S0N2708 : Budget r0042Packed 42 r0042Den 0 2708 6747 := @join r0042Packed 42 r0042Den 0 1536 1172 4454 2293 r0042S0N1536 r0042S1536N1172
theorem r0042 : (∑ j : Row, |coeff 42 j|) ≤ 8/10^11 :=
  close_row 42 (p:=r0042Packed) (d:=r0042Den) (b:=6747) r0042Bits r0042Scale (by decide) r0042S0N2708
#print axioms r0042
end HopfSpec.MixedReport.FrozenRows.RowBatch
