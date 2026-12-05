import Round2uBatch2506P0
import Round2uBatch2506P1
import Round2uBatch2506P2
import Round2uBatch2506P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2506S0N1536 : Budget r2506Packed 2506 r2506Den 0 1536 96 := @join r2506Packed 2506 r2506Den 0 768 768 48 48 r2506Part0 r2506Part1
private theorem r2506S1536N1172 : Budget r2506Packed 2506 r2506Den 1536 1172 6209 := @join r2506Packed 2506 r2506Den 1536 768 404 48 6161 r2506Part2 r2506Part3
private theorem r2506S0N2708 : Budget r2506Packed 2506 r2506Den 0 2708 6305 := @join r2506Packed 2506 r2506Den 0 1536 1172 96 6209 r2506S0N1536 r2506S1536N1172
theorem r2506 : (∑ j : Row, |coeff 2506 j|) ≤ 8/10^11 :=
  close_row 2506 (p:=r2506Packed) (d:=r2506Den) (b:=6305) r2506Bits r2506Scale (by decide) r2506S0N2708
#print axioms r2506
end HopfSpec.MixedReport.FrozenRows.RowBatch
