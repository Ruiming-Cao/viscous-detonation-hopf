import Round2uBatch2460P0
import Round2uBatch2460P1
import Round2uBatch2460P2
import Round2uBatch2460P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2460S0N1536 : Budget r2460Packed 2460 r2460Den 0 1536 96 := @join r2460Packed 2460 r2460Den 0 768 768 48 48 r2460Part0 r2460Part1
private theorem r2460S1536N1172 : Budget r2460Packed 2460 r2460Den 1536 1172 1228 := @join r2460Packed 2460 r2460Den 1536 768 404 48 1180 r2460Part2 r2460Part3
private theorem r2460S0N2708 : Budget r2460Packed 2460 r2460Den 0 2708 1324 := @join r2460Packed 2460 r2460Den 0 1536 1172 96 1228 r2460S0N1536 r2460S1536N1172
theorem r2460 : (∑ j : Row, |coeff 2460 j|) ≤ 8/10^11 :=
  close_row 2460 (p:=r2460Packed) (d:=r2460Den) (b:=1324) r2460Bits r2460Scale (by decide) r2460S0N2708
#print axioms r2460
end HopfSpec.MixedReport.FrozenRows.RowBatch
