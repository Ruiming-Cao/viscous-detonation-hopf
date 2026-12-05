import Round2uBatch1317P0
import Round2uBatch1317P1
import Round2uBatch1317P2
import Round2uBatch1317P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1317S0N1536 : Budget r1317Packed 1317 r1317Den 0 1536 529 := @join r1317Packed 1317 r1317Den 0 768 768 48 481 r1317Part0 r1317Part1
private theorem r1317S1536N1172 : Budget r1317Packed 1317 r1317Den 1536 1172 1425 := @join r1317Packed 1317 r1317Den 1536 768 404 1400 25 r1317Part2 r1317Part3
private theorem r1317S0N2708 : Budget r1317Packed 1317 r1317Den 0 2708 1954 := @join r1317Packed 1317 r1317Den 0 1536 1172 529 1425 r1317S0N1536 r1317S1536N1172
theorem r1317 : (∑ j : Row, |coeff 1317 j|) ≤ 8/10^11 :=
  close_row 1317 (p:=r1317Packed) (d:=r1317Den) (b:=1954) r1317Bits r1317Scale (by decide) r1317S0N2708
#print axioms r1317
end HopfSpec.MixedReport.FrozenRows.RowBatch
