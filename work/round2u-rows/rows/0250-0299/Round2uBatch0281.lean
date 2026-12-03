import Round2uBatch0281P0
import Round2uBatch0281P1
import Round2uBatch0281P2
import Round2uBatch0281P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0281S0N1536 : Budget r0281Packed 281 r0281Den 0 1536 2187 := @join r0281Packed 281 r0281Den 0 768 768 838 1349 r0281Part0 r0281Part1
private theorem r0281S1536N1172 : Budget r0281Packed 281 r0281Den 1536 1172 1416 := @join r0281Packed 281 r0281Den 1536 768 404 1391 25 r0281Part2 r0281Part3
private theorem r0281S0N2708 : Budget r0281Packed 281 r0281Den 0 2708 3603 := @join r0281Packed 281 r0281Den 0 1536 1172 2187 1416 r0281S0N1536 r0281S1536N1172
theorem r0281 : (∑ j : Row, |coeff 281 j|) ≤ 8/10^11 :=
  close_row 281 (p:=r0281Packed) (d:=r0281Den) (b:=3603) r0281Bits r0281Scale (by decide) r0281S0N2708
#print axioms r0281
end HopfSpec.MixedReport.FrozenRows.RowBatch
