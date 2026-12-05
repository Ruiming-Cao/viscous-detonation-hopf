import Round2uBatch0897P0
import Round2uBatch0897P1
import Round2uBatch0897P2
import Round2uBatch0897P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0897S0N1536 : Budget r0897Packed 897 r0897Den 0 1536 1174 := @join r0897Packed 897 r0897Den 0 768 768 48 1126 r0897Part0 r0897Part1
private theorem r0897S1536N1172 : Budget r0897Packed 897 r0897Den 1536 1172 1337 := @join r0897Packed 897 r0897Den 1536 768 404 1312 25 r0897Part2 r0897Part3
private theorem r0897S0N2708 : Budget r0897Packed 897 r0897Den 0 2708 2511 := @join r0897Packed 897 r0897Den 0 1536 1172 1174 1337 r0897S0N1536 r0897S1536N1172
theorem r0897 : (∑ j : Row, |coeff 897 j|) ≤ 8/10^11 :=
  close_row 897 (p:=r0897Packed) (d:=r0897Den) (b:=2511) r0897Bits r0897Scale (by decide) r0897S0N2708
#print axioms r0897
end HopfSpec.MixedReport.FrozenRows.RowBatch
