import Round2uBatch2294P0
import Round2uBatch2294P1
import Round2uBatch2294P2
import Round2uBatch2294P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2294S0N1536 : Budget r2294Packed 2294 r2294Den 0 1536 96 := @join r2294Packed 2294 r2294Den 0 768 768 48 48 r2294Part0 r2294Part1
private theorem r2294S1536N1172 : Budget r2294Packed 2294 r2294Den 1536 1172 348 := @join r2294Packed 2294 r2294Den 1536 768 404 140 208 r2294Part2 r2294Part3
private theorem r2294S0N2708 : Budget r2294Packed 2294 r2294Den 0 2708 444 := @join r2294Packed 2294 r2294Den 0 1536 1172 96 348 r2294S0N1536 r2294S1536N1172
theorem r2294 : (∑ j : Row, |coeff 2294 j|) ≤ 8/10^11 :=
  close_row 2294 (p:=r2294Packed) (d:=r2294Den) (b:=444) r2294Bits r2294Scale (by decide) r2294S0N2708
#print axioms r2294
end HopfSpec.MixedReport.FrozenRows.RowBatch
