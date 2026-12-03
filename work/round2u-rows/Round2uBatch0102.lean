import Round2uBatch0102P0
import Round2uBatch0102P1
import Round2uBatch0102P2
import Round2uBatch0102P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0102S0N1536 : Budget r0102Packed 102 r0102Den 0 1536 4269 := @join r0102Packed 102 r0102Den 0 768 768 2025 2244 r0102Part0 r0102Part1
private theorem r0102S1536N1172 : Budget r0102Packed 102 r0102Den 1536 1172 2442 := @join r0102Packed 102 r0102Den 1536 768 404 2416 26 r0102Part2 r0102Part3
private theorem r0102S0N2708 : Budget r0102Packed 102 r0102Den 0 2708 6711 := @join r0102Packed 102 r0102Den 0 1536 1172 4269 2442 r0102S0N1536 r0102S1536N1172
theorem r0102 : (∑ j : Row, |coeff 102 j|) ≤ 8/10^11 :=
  close_row 102 (p:=r0102Packed) (d:=r0102Den) (b:=6711) r0102Bits r0102Scale (by decide) r0102S0N2708
#print axioms r0102
end HopfSpec.MixedReport.FrozenRows.RowBatch
