import Round2uBatch2454P0
import Round2uBatch2454P1
import Round2uBatch2454P2
import Round2uBatch2454P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2454S0N1536 : Budget r2454Packed 2454 r2454Den 0 1536 96 := @join r2454Packed 2454 r2454Den 0 768 768 48 48 r2454Part0 r2454Part1
private theorem r2454S1536N1172 : Budget r2454Packed 2454 r2454Den 1536 1172 4392 := @join r2454Packed 2454 r2454Den 1536 768 404 48 4344 r2454Part2 r2454Part3
private theorem r2454S0N2708 : Budget r2454Packed 2454 r2454Den 0 2708 4488 := @join r2454Packed 2454 r2454Den 0 1536 1172 96 4392 r2454S0N1536 r2454S1536N1172
theorem r2454 : (∑ j : Row, |coeff 2454 j|) ≤ 8/10^11 :=
  close_row 2454 (p:=r2454Packed) (d:=r2454Den) (b:=4488) r2454Bits r2454Scale (by decide) r2454S0N2708
#print axioms r2454
end HopfSpec.MixedReport.FrozenRows.RowBatch
