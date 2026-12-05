import Round2uBatch2141P0
import Round2uBatch2141P1
import Round2uBatch2141P2
import Round2uBatch2141P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2141S0N1536 : Budget r2141Packed 2141 r2141Den 0 1536 96 := @join r2141Packed 2141 r2141Den 0 768 768 48 48 r2141Part0 r2141Part1
private theorem r2141S1536N1172 : Budget r2141Packed 2141 r2141Den 1536 1172 182 := @join r2141Packed 2141 r2141Den 1536 768 404 157 25 r2141Part2 r2141Part3
private theorem r2141S0N2708 : Budget r2141Packed 2141 r2141Den 0 2708 278 := @join r2141Packed 2141 r2141Den 0 1536 1172 96 182 r2141S0N1536 r2141S1536N1172
theorem r2141 : (∑ j : Row, |coeff 2141 j|) ≤ 8/10^11 :=
  close_row 2141 (p:=r2141Packed) (d:=r2141Den) (b:=278) r2141Bits r2141Scale (by decide) r2141S0N2708
#print axioms r2141
end HopfSpec.MixedReport.FrozenRows.RowBatch
