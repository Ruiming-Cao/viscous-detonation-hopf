import Round2uBatch0094P0
import Round2uBatch0094P1
import Round2uBatch0094P2
import Round2uBatch0094P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0094S0N1536 : Budget r0094Packed 94 r0094Den 0 1536 4237 := @join r0094Packed 94 r0094Den 0 768 768 2050 2187 r0094Part0 r0094Part1
private theorem r0094S1536N1172 : Budget r0094Packed 94 r0094Den 1536 1172 2324 := @join r0094Packed 94 r0094Den 1536 768 404 2299 25 r0094Part2 r0094Part3
private theorem r0094S0N2708 : Budget r0094Packed 94 r0094Den 0 2708 6561 := @join r0094Packed 94 r0094Den 0 1536 1172 4237 2324 r0094S0N1536 r0094S1536N1172
theorem r0094 : (∑ j : Row, |coeff 94 j|) ≤ 8/10^11 :=
  close_row 94 (p:=r0094Packed) (d:=r0094Den) (b:=6561) r0094Bits r0094Scale (by decide) r0094S0N2708
#print axioms r0094
end HopfSpec.MixedReport.FrozenRows.RowBatch
