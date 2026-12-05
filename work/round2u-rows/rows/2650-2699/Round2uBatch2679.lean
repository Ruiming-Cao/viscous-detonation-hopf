import Round2uBatch2679P0
import Round2uBatch2679P1
import Round2uBatch2679P2
import Round2uBatch2679P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2679S0N1536 : Budget r2679Packed 2679 r2679Den 0 1536 96 := @join r2679Packed 2679 r2679Den 0 768 768 48 48 r2679Part0 r2679Part1
private theorem r2679S1536N1172 : Budget r2679Packed 2679 r2679Den 1536 1172 1142 := @join r2679Packed 2679 r2679Den 1536 768 404 48 1094 r2679Part2 r2679Part3
private theorem r2679S0N2708 : Budget r2679Packed 2679 r2679Den 0 2708 1238 := @join r2679Packed 2679 r2679Den 0 1536 1172 96 1142 r2679S0N1536 r2679S1536N1172
theorem r2679 : (∑ j : Row, |coeff 2679 j|) ≤ 8/10^11 :=
  close_row 2679 (p:=r2679Packed) (d:=r2679Den) (b:=1238) r2679Bits r2679Scale (by decide) r2679S0N2708
#print axioms r2679
end HopfSpec.MixedReport.FrozenRows.RowBatch
