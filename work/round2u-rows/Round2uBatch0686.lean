import Round2uBatch0686P0
import Round2uBatch0686P1
import Round2uBatch0686P2
import Round2uBatch0686P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0686S0N1536 : Budget r0686Packed 686 r0686Den 0 1536 2562 := @join r0686Packed 686 r0686Den 0 768 768 323 2239 r0686Part0 r0686Part1
private theorem r0686S1536N1172 : Budget r0686Packed 686 r0686Den 1536 1172 2461 := @join r0686Packed 686 r0686Den 1536 768 404 2436 25 r0686Part2 r0686Part3
private theorem r0686S0N2708 : Budget r0686Packed 686 r0686Den 0 2708 5023 := @join r0686Packed 686 r0686Den 0 1536 1172 2562 2461 r0686S0N1536 r0686S1536N1172
theorem r0686 : (∑ j : Row, |coeff 686 j|) ≤ 8/10^11 :=
  close_row 686 (p:=r0686Packed) (d:=r0686Den) (b:=5023) r0686Bits r0686Scale (by decide) r0686S0N2708
#print axioms r0686
end HopfSpec.MixedReport.FrozenRows.RowBatch
