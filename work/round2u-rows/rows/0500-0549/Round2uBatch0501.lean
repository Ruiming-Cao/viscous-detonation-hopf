import Round2uBatch0501P0
import Round2uBatch0501P1
import Round2uBatch0501P2
import Round2uBatch0501P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0501S0N1536 : Budget r0501Packed 501 r0501Den 0 1536 1849 := @join r0501Packed 501 r0501Den 0 768 768 500 1349 r0501Part0 r0501Part1
private theorem r0501S1536N1172 : Budget r0501Packed 501 r0501Den 1536 1172 1308 := @join r0501Packed 501 r0501Den 1536 768 404 1283 25 r0501Part2 r0501Part3
private theorem r0501S0N2708 : Budget r0501Packed 501 r0501Den 0 2708 3157 := @join r0501Packed 501 r0501Den 0 1536 1172 1849 1308 r0501S0N1536 r0501S1536N1172
theorem r0501 : (∑ j : Row, |coeff 501 j|) ≤ 8/10^11 :=
  close_row 501 (p:=r0501Packed) (d:=r0501Den) (b:=3157) r0501Bits r0501Scale (by decide) r0501S0N2708
#print axioms r0501
end HopfSpec.MixedReport.FrozenRows.RowBatch
