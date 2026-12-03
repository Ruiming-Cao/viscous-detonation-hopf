import Round2uBatch0343P0
import Round2uBatch0343P1
import Round2uBatch0343P2
import Round2uBatch0343P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0343S0N1536 : Budget r0343Packed 343 r0343Den 0 1536 1224 := @join r0343Packed 343 r0343Den 0 768 768 478 746 r0343Part0 r0343Part1
private theorem r0343S1536N1172 : Budget r0343Packed 343 r0343Den 1536 1172 855 := @join r0343Packed 343 r0343Den 1536 768 404 830 25 r0343Part2 r0343Part3
private theorem r0343S0N2708 : Budget r0343Packed 343 r0343Den 0 2708 2079 := @join r0343Packed 343 r0343Den 0 1536 1172 1224 855 r0343S0N1536 r0343S1536N1172
theorem r0343 : (∑ j : Row, |coeff 343 j|) ≤ 8/10^11 :=
  close_row 343 (p:=r0343Packed) (d:=r0343Den) (b:=2079) r0343Bits r0343Scale (by decide) r0343S0N2708
#print axioms r0343
end HopfSpec.MixedReport.FrozenRows.RowBatch
