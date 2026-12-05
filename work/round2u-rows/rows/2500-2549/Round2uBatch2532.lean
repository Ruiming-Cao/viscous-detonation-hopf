import Round2uBatch2532P0
import Round2uBatch2532P1
import Round2uBatch2532P2
import Round2uBatch2532P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2532S0N1536 : Budget r2532Packed 2532 r2532Den 0 1536 96 := @join r2532Packed 2532 r2532Den 0 768 768 48 48 r2532Part0 r2532Part1
private theorem r2532S1536N1172 : Budget r2532Packed 2532 r2532Den 1536 1172 860 := @join r2532Packed 2532 r2532Den 1536 768 404 48 812 r2532Part2 r2532Part3
private theorem r2532S0N2708 : Budget r2532Packed 2532 r2532Den 0 2708 956 := @join r2532Packed 2532 r2532Den 0 1536 1172 96 860 r2532S0N1536 r2532S1536N1172
theorem r2532 : (∑ j : Row, |coeff 2532 j|) ≤ 8/10^11 :=
  close_row 2532 (p:=r2532Packed) (d:=r2532Den) (b:=956) r2532Bits r2532Scale (by decide) r2532S0N2708
#print axioms r2532
end HopfSpec.MixedReport.FrozenRows.RowBatch
