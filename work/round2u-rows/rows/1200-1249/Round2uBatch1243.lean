import Round2uBatch1243P0
import Round2uBatch1243P1
import Round2uBatch1243P2
import Round2uBatch1243P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1243S0N1536 : Budget r1243Packed 1243 r1243Den 0 1536 503 := @join r1243Packed 1243 r1243Den 0 768 768 48 455 r1243Part0 r1243Part1
private theorem r1243S1536N1172 : Budget r1243Packed 1243 r1243Den 1536 1172 786 := @join r1243Packed 1243 r1243Den 1536 768 404 761 25 r1243Part2 r1243Part3
private theorem r1243S0N2708 : Budget r1243Packed 1243 r1243Den 0 2708 1289 := @join r1243Packed 1243 r1243Den 0 1536 1172 503 786 r1243S0N1536 r1243S1536N1172
theorem r1243 : (∑ j : Row, |coeff 1243 j|) ≤ 8/10^11 :=
  close_row 1243 (p:=r1243Packed) (d:=r1243Den) (b:=1289) r1243Bits r1243Scale (by decide) r1243S0N2708
#print axioms r1243
end HopfSpec.MixedReport.FrozenRows.RowBatch
