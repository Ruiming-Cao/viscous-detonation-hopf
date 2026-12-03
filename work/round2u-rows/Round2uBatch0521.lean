import Round2uBatch0521P0
import Round2uBatch0521P1
import Round2uBatch0521P2
import Round2uBatch0521P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0521S0N1536 : Budget r0521Packed 521 r0521Den 0 1536 1862 := @join r0521Packed 521 r0521Den 0 768 768 470 1392 r0521Part0 r0521Part1
private theorem r0521S1536N1172 : Budget r0521Packed 521 r0521Den 1536 1172 1368 := @join r0521Packed 521 r0521Den 1536 768 404 1343 25 r0521Part2 r0521Part3
private theorem r0521S0N2708 : Budget r0521Packed 521 r0521Den 0 2708 3230 := @join r0521Packed 521 r0521Den 0 1536 1172 1862 1368 r0521S0N1536 r0521S1536N1172
theorem r0521 : (∑ j : Row, |coeff 521 j|) ≤ 8/10^11 :=
  close_row 521 (p:=r0521Packed) (d:=r0521Den) (b:=3230) r0521Bits r0521Scale (by decide) r0521S0N2708
#print axioms r0521
end HopfSpec.MixedReport.FrozenRows.RowBatch
