import Round2uBatch2088P0
import Round2uBatch2088P1
import Round2uBatch2088P2
import Round2uBatch2088P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2088S0N1536 : Budget r2088Packed 2088 r2088Den 0 1536 96 := @join r2088Packed 2088 r2088Den 0 768 768 48 48 r2088Part0 r2088Part1
private theorem r2088S1536N1172 : Budget r2088Packed 2088 r2088Den 1536 1172 158 := @join r2088Packed 2088 r2088Den 1536 768 404 133 25 r2088Part2 r2088Part3
private theorem r2088S0N2708 : Budget r2088Packed 2088 r2088Den 0 2708 254 := @join r2088Packed 2088 r2088Den 0 1536 1172 96 158 r2088S0N1536 r2088S1536N1172
theorem r2088 : (∑ j : Row, |coeff 2088 j|) ≤ 8/10^11 :=
  close_row 2088 (p:=r2088Packed) (d:=r2088Den) (b:=254) r2088Bits r2088Scale (by decide) r2088S0N2708
#print axioms r2088
end HopfSpec.MixedReport.FrozenRows.RowBatch
