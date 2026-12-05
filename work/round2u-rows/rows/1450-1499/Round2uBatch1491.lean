import Round2uBatch1491P0
import Round2uBatch1491P1
import Round2uBatch1491P2
import Round2uBatch1491P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1491S0N1536 : Budget r1491Packed 1491 r1491Den 0 1536 158 := @join r1491Packed 1491 r1491Den 0 768 768 48 110 r1491Part0 r1491Part1
private theorem r1491S1536N1172 : Budget r1491Packed 1491 r1491Den 1536 1172 779 := @join r1491Packed 1491 r1491Den 1536 768 404 754 25 r1491Part2 r1491Part3
private theorem r1491S0N2708 : Budget r1491Packed 1491 r1491Den 0 2708 937 := @join r1491Packed 1491 r1491Den 0 1536 1172 158 779 r1491S0N1536 r1491S1536N1172
theorem r1491 : (∑ j : Row, |coeff 1491 j|) ≤ 8/10^11 :=
  close_row 1491 (p:=r1491Packed) (d:=r1491Den) (b:=937) r1491Bits r1491Scale (by decide) r1491S0N2708
#print axioms r1491
end HopfSpec.MixedReport.FrozenRows.RowBatch
