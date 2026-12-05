import Round2uBatch1281P0
import Round2uBatch1281P1
import Round2uBatch1281P2
import Round2uBatch1281P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1281S0N1536 : Budget r1281Packed 1281 r1281Den 0 1536 620 := @join r1281Packed 1281 r1281Den 0 768 768 48 572 r1281Part0 r1281Part1
private theorem r1281S1536N1172 : Budget r1281Packed 1281 r1281Den 1536 1172 1464 := @join r1281Packed 1281 r1281Den 1536 768 404 1439 25 r1281Part2 r1281Part3
private theorem r1281S0N2708 : Budget r1281Packed 1281 r1281Den 0 2708 2084 := @join r1281Packed 1281 r1281Den 0 1536 1172 620 1464 r1281S0N1536 r1281S1536N1172
theorem r1281 : (∑ j : Row, |coeff 1281 j|) ≤ 8/10^11 :=
  close_row 1281 (p:=r1281Packed) (d:=r1281Den) (b:=2084) r1281Bits r1281Scale (by decide) r1281S0N2708
#print axioms r1281
end HopfSpec.MixedReport.FrozenRows.RowBatch
