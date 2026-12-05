import Round2uBatch2539P0
import Round2uBatch2539P1
import Round2uBatch2539P2
import Round2uBatch2539P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2539S0N1536 : Budget r2539Packed 2539 r2539Den 0 1536 96 := @join r2539Packed 2539 r2539Den 0 768 768 48 48 r2539Part0 r2539Part1
private theorem r2539S1536N1172 : Budget r2539Packed 2539 r2539Den 1536 1172 935 := @join r2539Packed 2539 r2539Den 1536 768 404 48 887 r2539Part2 r2539Part3
private theorem r2539S0N2708 : Budget r2539Packed 2539 r2539Den 0 2708 1031 := @join r2539Packed 2539 r2539Den 0 1536 1172 96 935 r2539S0N1536 r2539S1536N1172
theorem r2539 : (∑ j : Row, |coeff 2539 j|) ≤ 8/10^11 :=
  close_row 2539 (p:=r2539Packed) (d:=r2539Den) (b:=1031) r2539Bits r2539Scale (by decide) r2539S0N2708
#print axioms r2539
end HopfSpec.MixedReport.FrozenRows.RowBatch
