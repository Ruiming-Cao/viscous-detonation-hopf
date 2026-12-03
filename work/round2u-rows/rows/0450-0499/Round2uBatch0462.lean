import Round2uBatch0462P0
import Round2uBatch0462P1
import Round2uBatch0462P2
import Round2uBatch0462P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0462S0N1536 : Budget r0462Packed 462 r0462Den 0 1536 3320 := @join r0462Packed 462 r0462Den 0 768 768 953 2367 r0462Part0 r0462Part1
private theorem r0462S1536N1172 : Budget r0462Packed 462 r0462Den 1536 1172 2262 := @join r0462Packed 462 r0462Den 1536 768 404 2236 26 r0462Part2 r0462Part3
private theorem r0462S0N2708 : Budget r0462Packed 462 r0462Den 0 2708 5582 := @join r0462Packed 462 r0462Den 0 1536 1172 3320 2262 r0462S0N1536 r0462S1536N1172
theorem r0462 : (∑ j : Row, |coeff 462 j|) ≤ 8/10^11 :=
  close_row 462 (p:=r0462Packed) (d:=r0462Den) (b:=5582) r0462Bits r0462Scale (by decide) r0462S0N2708
#print axioms r0462
end HopfSpec.MixedReport.FrozenRows.RowBatch
