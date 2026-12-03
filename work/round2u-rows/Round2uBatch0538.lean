import Round2uBatch0538P0
import Round2uBatch0538P1
import Round2uBatch0538P2
import Round2uBatch0538P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0538S0N1536 : Budget r0538Packed 538 r0538Den 0 1536 3025 := @join r0538Packed 538 r0538Den 0 768 768 746 2279 r0538Part0 r0538Part1
private theorem r0538S1536N1172 : Budget r0538Packed 538 r0538Den 1536 1172 2364 := @join r0538Packed 538 r0538Den 1536 768 404 2338 26 r0538Part2 r0538Part3
private theorem r0538S0N2708 : Budget r0538Packed 538 r0538Den 0 2708 5389 := @join r0538Packed 538 r0538Den 0 1536 1172 3025 2364 r0538S0N1536 r0538S1536N1172
theorem r0538 : (∑ j : Row, |coeff 538 j|) ≤ 8/10^11 :=
  close_row 538 (p:=r0538Packed) (d:=r0538Den) (b:=5389) r0538Bits r0538Scale (by decide) r0538S0N2708
#print axioms r0538
end HopfSpec.MixedReport.FrozenRows.RowBatch
