import Round2uBatch0294P0
import Round2uBatch0294P1
import Round2uBatch0294P2
import Round2uBatch0294P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0294S0N1536 : Budget r0294Packed 294 r0294Den 0 1536 3761 := @join r0294Packed 294 r0294Den 0 768 768 1470 2291 r0294Part0 r0294Part1
private theorem r0294S1536N1172 : Budget r0294Packed 294 r0294Den 1536 1172 2240 := @join r0294Packed 294 r0294Den 1536 768 404 2215 25 r0294Part2 r0294Part3
private theorem r0294S0N2708 : Budget r0294Packed 294 r0294Den 0 2708 6001 := @join r0294Packed 294 r0294Den 0 1536 1172 3761 2240 r0294S0N1536 r0294S1536N1172
theorem r0294 : (∑ j : Row, |coeff 294 j|) ≤ 8/10^11 :=
  close_row 294 (p:=r0294Packed) (d:=r0294Den) (b:=6001) r0294Bits r0294Scale (by decide) r0294S0N2708
#print axioms r0294
end HopfSpec.MixedReport.FrozenRows.RowBatch
