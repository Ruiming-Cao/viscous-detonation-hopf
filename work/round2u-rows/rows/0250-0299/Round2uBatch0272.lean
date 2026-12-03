import Round2uBatch0272P0
import Round2uBatch0272P1
import Round2uBatch0272P2
import Round2uBatch0272P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0272S0N1536 : Budget r0272Packed 272 r0272Den 0 1536 945 := @join r0272Packed 272 r0272Den 0 768 768 376 569 r0272Part0 r0272Part1
private theorem r0272S1536N1172 : Budget r0272Packed 272 r0272Den 1536 1172 601 := @join r0272Packed 272 r0272Den 1536 768 404 576 25 r0272Part2 r0272Part3
private theorem r0272S0N2708 : Budget r0272Packed 272 r0272Den 0 2708 1546 := @join r0272Packed 272 r0272Den 0 1536 1172 945 601 r0272S0N1536 r0272S1536N1172
theorem r0272 : (∑ j : Row, |coeff 272 j|) ≤ 8/10^11 :=
  close_row 272 (p:=r0272Packed) (d:=r0272Den) (b:=1546) r0272Bits r0272Scale (by decide) r0272S0N2708
#print axioms r0272
end HopfSpec.MixedReport.FrozenRows.RowBatch
