import Round2uBatch1990P0
import Round2uBatch1990P1
import Round2uBatch1990P2
import Round2uBatch1990P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1990S0N1536 : Budget r1990Packed 1990 r1990Den 0 1536 96 := @join r1990Packed 1990 r1990Den 0 768 768 48 48 r1990Part0 r1990Part1
private theorem r1990S1536N1172 : Budget r1990Packed 1990 r1990Den 1536 1172 799 := @join r1990Packed 1990 r1990Den 1536 768 404 774 25 r1990Part2 r1990Part3
private theorem r1990S0N2708 : Budget r1990Packed 1990 r1990Den 0 2708 895 := @join r1990Packed 1990 r1990Den 0 1536 1172 96 799 r1990S0N1536 r1990S1536N1172
theorem r1990 : (∑ j : Row, |coeff 1990 j|) ≤ 8/10^11 :=
  close_row 1990 (p:=r1990Packed) (d:=r1990Den) (b:=895) r1990Bits r1990Scale (by decide) r1990S0N2708
#print axioms r1990
end HopfSpec.MixedReport.FrozenRows.RowBatch
