import Round2uBatch2651P0
import Round2uBatch2651P1
import Round2uBatch2651P2
import Round2uBatch2651P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2651S0N1536 : Budget r2651Packed 2651 r2651Den 0 1536 96 := @join r2651Packed 2651 r2651Den 0 768 768 48 48 r2651Part0 r2651Part1
private theorem r2651S1536N1172 : Budget r2651Packed 2651 r2651Den 1536 1172 1194 := @join r2651Packed 2651 r2651Den 1536 768 404 48 1146 r2651Part2 r2651Part3
private theorem r2651S0N2708 : Budget r2651Packed 2651 r2651Den 0 2708 1290 := @join r2651Packed 2651 r2651Den 0 1536 1172 96 1194 r2651S0N1536 r2651S1536N1172
theorem r2651 : (∑ j : Row, |coeff 2651 j|) ≤ 8/10^11 :=
  close_row 2651 (p:=r2651Packed) (d:=r2651Den) (b:=1290) r2651Bits r2651Scale (by decide) r2651S0N2708
#print axioms r2651
end HopfSpec.MixedReport.FrozenRows.RowBatch
