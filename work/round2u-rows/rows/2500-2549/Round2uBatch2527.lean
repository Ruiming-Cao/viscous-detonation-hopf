import Round2uBatch2527P0
import Round2uBatch2527P1
import Round2uBatch2527P2
import Round2uBatch2527P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2527S0N1536 : Budget r2527Packed 2527 r2527Den 0 1536 96 := @join r2527Packed 2527 r2527Den 0 768 768 48 48 r2527Part0 r2527Part1
private theorem r2527S1536N1172 : Budget r2527Packed 2527 r2527Den 1536 1172 1148 := @join r2527Packed 2527 r2527Den 1536 768 404 48 1100 r2527Part2 r2527Part3
private theorem r2527S0N2708 : Budget r2527Packed 2527 r2527Den 0 2708 1244 := @join r2527Packed 2527 r2527Den 0 1536 1172 96 1148 r2527S0N1536 r2527S1536N1172
theorem r2527 : (∑ j : Row, |coeff 2527 j|) ≤ 8/10^11 :=
  close_row 2527 (p:=r2527Packed) (d:=r2527Den) (b:=1244) r2527Bits r2527Scale (by decide) r2527S0N2708
#print axioms r2527
end HopfSpec.MixedReport.FrozenRows.RowBatch
