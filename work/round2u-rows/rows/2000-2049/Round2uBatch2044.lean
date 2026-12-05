import Round2uBatch2044P0
import Round2uBatch2044P1
import Round2uBatch2044P2
import Round2uBatch2044P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2044S0N1536 : Budget r2044Packed 2044 r2044Den 0 1536 96 := @join r2044Packed 2044 r2044Den 0 768 768 48 48 r2044Part0 r2044Part1
private theorem r2044S1536N1172 : Budget r2044Packed 2044 r2044Den 1536 1172 213 := @join r2044Packed 2044 r2044Den 1536 768 404 188 25 r2044Part2 r2044Part3
private theorem r2044S0N2708 : Budget r2044Packed 2044 r2044Den 0 2708 309 := @join r2044Packed 2044 r2044Den 0 1536 1172 96 213 r2044S0N1536 r2044S1536N1172
theorem r2044 : (∑ j : Row, |coeff 2044 j|) ≤ 8/10^11 :=
  close_row 2044 (p:=r2044Packed) (d:=r2044Den) (b:=309) r2044Bits r2044Scale (by decide) r2044S0N2708
#print axioms r2044
end HopfSpec.MixedReport.FrozenRows.RowBatch
