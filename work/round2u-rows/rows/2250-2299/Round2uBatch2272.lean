import Round2uBatch2272P0
import Round2uBatch2272P1
import Round2uBatch2272P2
import Round2uBatch2272P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2272S0N1536 : Budget r2272Packed 2272 r2272Den 0 1536 96 := @join r2272Packed 2272 r2272Den 0 768 768 48 48 r2272Part0 r2272Part1
private theorem r2272S1536N1172 : Budget r2272Packed 2272 r2272Den 1536 1172 112 := @join r2272Packed 2272 r2272Den 1536 768 404 67 45 r2272Part2 r2272Part3
private theorem r2272S0N2708 : Budget r2272Packed 2272 r2272Den 0 2708 208 := @join r2272Packed 2272 r2272Den 0 1536 1172 96 112 r2272S0N1536 r2272S1536N1172
theorem r2272 : (∑ j : Row, |coeff 2272 j|) ≤ 8/10^11 :=
  close_row 2272 (p:=r2272Packed) (d:=r2272Den) (b:=208) r2272Bits r2272Scale (by decide) r2272S0N2708
#print axioms r2272
end HopfSpec.MixedReport.FrozenRows.RowBatch
