import Round2uBatch2232P0
import Round2uBatch2232P1
import Round2uBatch2232P2
import Round2uBatch2232P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2232S0N1536 : Budget r2232Packed 2232 r2232Den 0 1536 96 := @join r2232Packed 2232 r2232Den 0 768 768 48 48 r2232Part0 r2232Part1
private theorem r2232S1536N1172 : Budget r2232Packed 2232 r2232Den 1536 1172 106 := @join r2232Packed 2232 r2232Den 1536 768 404 79 27 r2232Part2 r2232Part3
private theorem r2232S0N2708 : Budget r2232Packed 2232 r2232Den 0 2708 202 := @join r2232Packed 2232 r2232Den 0 1536 1172 96 106 r2232S0N1536 r2232S1536N1172
theorem r2232 : (∑ j : Row, |coeff 2232 j|) ≤ 8/10^11 :=
  close_row 2232 (p:=r2232Packed) (d:=r2232Den) (b:=202) r2232Bits r2232Scale (by decide) r2232S0N2708
#print axioms r2232
end HopfSpec.MixedReport.FrozenRows.RowBatch
