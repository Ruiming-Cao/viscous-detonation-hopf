import Round2uBatch2059P0
import Round2uBatch2059P1
import Round2uBatch2059P2
import Round2uBatch2059P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2059S0N1536 : Budget r2059Packed 2059 r2059Den 0 1536 96 := @join r2059Packed 2059 r2059Den 0 768 768 48 48 r2059Part0 r2059Part1
private theorem r2059S1536N1172 : Budget r2059Packed 2059 r2059Den 1536 1172 253 := @join r2059Packed 2059 r2059Den 1536 768 404 228 25 r2059Part2 r2059Part3
private theorem r2059S0N2708 : Budget r2059Packed 2059 r2059Den 0 2708 349 := @join r2059Packed 2059 r2059Den 0 1536 1172 96 253 r2059S0N1536 r2059S1536N1172
theorem r2059 : (∑ j : Row, |coeff 2059 j|) ≤ 8/10^11 :=
  close_row 2059 (p:=r2059Packed) (d:=r2059Den) (b:=349) r2059Bits r2059Scale (by decide) r2059S0N2708
#print axioms r2059
end HopfSpec.MixedReport.FrozenRows.RowBatch
