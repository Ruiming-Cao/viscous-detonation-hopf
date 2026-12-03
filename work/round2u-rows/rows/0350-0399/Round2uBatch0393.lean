import Round2uBatch0393P0
import Round2uBatch0393P1
import Round2uBatch0393P2
import Round2uBatch0393P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0393S0N1536 : Budget r0393Packed 393 r0393Den 0 1536 1964 := @join r0393Packed 393 r0393Den 0 768 768 671 1293 r0393Part0 r0393Part1
private theorem r0393S1536N1172 : Budget r0393Packed 393 r0393Den 1536 1172 1299 := @join r0393Packed 393 r0393Den 1536 768 404 1274 25 r0393Part2 r0393Part3
private theorem r0393S0N2708 : Budget r0393Packed 393 r0393Den 0 2708 3263 := @join r0393Packed 393 r0393Den 0 1536 1172 1964 1299 r0393S0N1536 r0393S1536N1172
theorem r0393 : (∑ j : Row, |coeff 393 j|) ≤ 8/10^11 :=
  close_row 393 (p:=r0393Packed) (d:=r0393Den) (b:=3263) r0393Bits r0393Scale (by decide) r0393S0N2708
#print axioms r0393
end HopfSpec.MixedReport.FrozenRows.RowBatch
