import Round2uBatch0395P0
import Round2uBatch0395P1
import Round2uBatch0395P2
import Round2uBatch0395P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0395S0N1536 : Budget r0395Packed 395 r0395Den 0 1536 1141 := @join r0395Packed 395 r0395Den 0 768 768 424 717 r0395Part0 r0395Part1
private theorem r0395S1536N1172 : Budget r0395Packed 395 r0395Den 1536 1172 774 := @join r0395Packed 395 r0395Den 1536 768 404 749 25 r0395Part2 r0395Part3
private theorem r0395S0N2708 : Budget r0395Packed 395 r0395Den 0 2708 1915 := @join r0395Packed 395 r0395Den 0 1536 1172 1141 774 r0395S0N1536 r0395S1536N1172
theorem r0395 : (∑ j : Row, |coeff 395 j|) ≤ 8/10^11 :=
  close_row 395 (p:=r0395Packed) (d:=r0395Den) (b:=1915) r0395Bits r0395Scale (by decide) r0395S0N2708
#print axioms r0395
end HopfSpec.MixedReport.FrozenRows.RowBatch
