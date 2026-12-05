import Round2uBatch1272P0
import Round2uBatch1272P1
import Round2uBatch1272P2
import Round2uBatch1272P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1272S0N1536 : Budget r1272Packed 1272 r1272Den 0 1536 295 := @join r1272Packed 1272 r1272Den 0 768 768 48 247 r1272Part0 r1272Part1
private theorem r1272S1536N1172 : Budget r1272Packed 1272 r1272Den 1536 1172 600 := @join r1272Packed 1272 r1272Den 1536 768 404 575 25 r1272Part2 r1272Part3
private theorem r1272S0N2708 : Budget r1272Packed 1272 r1272Den 0 2708 895 := @join r1272Packed 1272 r1272Den 0 1536 1172 295 600 r1272S0N1536 r1272S1536N1172
theorem r1272 : (∑ j : Row, |coeff 1272 j|) ≤ 8/10^11 :=
  close_row 1272 (p:=r1272Packed) (d:=r1272Den) (b:=895) r1272Bits r1272Scale (by decide) r1272S0N2708
#print axioms r1272
end HopfSpec.MixedReport.FrozenRows.RowBatch
