import Round2uBatch1975P0
import Round2uBatch1975P1
import Round2uBatch1975P2
import Round2uBatch1975P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1975S0N1536 : Budget r1975Packed 1975 r1975Den 0 1536 96 := @join r1975Packed 1975 r1975Den 0 768 768 48 48 r1975Part0 r1975Part1
private theorem r1975S1536N1172 : Budget r1975Packed 1975 r1975Den 1536 1172 343 := @join r1975Packed 1975 r1975Den 1536 768 404 318 25 r1975Part2 r1975Part3
private theorem r1975S0N2708 : Budget r1975Packed 1975 r1975Den 0 2708 439 := @join r1975Packed 1975 r1975Den 0 1536 1172 96 343 r1975S0N1536 r1975S1536N1172
theorem r1975 : (∑ j : Row, |coeff 1975 j|) ≤ 8/10^11 :=
  close_row 1975 (p:=r1975Packed) (d:=r1975Den) (b:=439) r1975Bits r1975Scale (by decide) r1975S0N2708
#print axioms r1975
end HopfSpec.MixedReport.FrozenRows.RowBatch
