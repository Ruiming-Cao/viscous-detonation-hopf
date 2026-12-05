import Round2uBatch0908P0
import Round2uBatch0908P1
import Round2uBatch0908P2
import Round2uBatch0908P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0908S0N1536 : Budget r0908Packed 908 r0908Den 0 1536 520 := @join r0908Packed 908 r0908Den 0 768 768 48 472 r0908Part0 r0908Part1
private theorem r0908S1536N1172 : Budget r0908Packed 908 r0908Den 1536 1172 628 := @join r0908Packed 908 r0908Den 1536 768 404 603 25 r0908Part2 r0908Part3
private theorem r0908S0N2708 : Budget r0908Packed 908 r0908Den 0 2708 1148 := @join r0908Packed 908 r0908Den 0 1536 1172 520 628 r0908S0N1536 r0908S1536N1172
theorem r0908 : (∑ j : Row, |coeff 908 j|) ≤ 8/10^11 :=
  close_row 908 (p:=r0908Packed) (d:=r0908Den) (b:=1148) r0908Bits r0908Scale (by decide) r0908S0N2708
#print axioms r0908
end HopfSpec.MixedReport.FrozenRows.RowBatch
