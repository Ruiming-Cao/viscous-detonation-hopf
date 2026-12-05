import Round2uBatch2281P0
import Round2uBatch2281P1
import Round2uBatch2281P2
import Round2uBatch2281P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2281S0N1536 : Budget r2281Packed 2281 r2281Den 0 1536 96 := @join r2281Packed 2281 r2281Den 0 768 768 48 48 r2281Part0 r2281Part1
private theorem r2281S1536N1172 : Budget r2281Packed 2281 r2281Den 1536 1172 204 := @join r2281Packed 2281 r2281Den 1536 768 404 108 96 r2281Part2 r2281Part3
private theorem r2281S0N2708 : Budget r2281Packed 2281 r2281Den 0 2708 300 := @join r2281Packed 2281 r2281Den 0 1536 1172 96 204 r2281S0N1536 r2281S1536N1172
theorem r2281 : (∑ j : Row, |coeff 2281 j|) ≤ 8/10^11 :=
  close_row 2281 (p:=r2281Packed) (d:=r2281Den) (b:=300) r2281Bits r2281Scale (by decide) r2281S0N2708
#print axioms r2281
end HopfSpec.MixedReport.FrozenRows.RowBatch
