import Round2uBatch2521P0
import Round2uBatch2521P1
import Round2uBatch2521P2
import Round2uBatch2521P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2521S0N1536 : Budget r2521Packed 2521 r2521Den 0 1536 96 := @join r2521Packed 2521 r2521Den 0 768 768 48 48 r2521Part0 r2521Part1
private theorem r2521S1536N1172 : Budget r2521Packed 2521 r2521Den 1536 1172 3345 := @join r2521Packed 2521 r2521Den 1536 768 404 48 3297 r2521Part2 r2521Part3
private theorem r2521S0N2708 : Budget r2521Packed 2521 r2521Den 0 2708 3441 := @join r2521Packed 2521 r2521Den 0 1536 1172 96 3345 r2521S0N1536 r2521S1536N1172
theorem r2521 : (∑ j : Row, |coeff 2521 j|) ≤ 8/10^11 :=
  close_row 2521 (p:=r2521Packed) (d:=r2521Den) (b:=3441) r2521Bits r2521Scale (by decide) r2521S0N2708
#print axioms r2521
end HopfSpec.MixedReport.FrozenRows.RowBatch
