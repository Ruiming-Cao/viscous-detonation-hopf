import Round2uBatch0273P0
import Round2uBatch0273P1
import Round2uBatch0273P2
import Round2uBatch0273P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0273S0N1536 : Budget r0273Packed 273 r0273Den 0 1536 2137 := @join r0273Packed 273 r0273Den 0 768 768 846 1291 r0273Part0 r0273Part1
private theorem r0273S1536N1172 : Budget r0273Packed 273 r0273Den 1536 1172 1411 := @join r0273Packed 273 r0273Den 1536 768 404 1386 25 r0273Part2 r0273Part3
private theorem r0273S0N2708 : Budget r0273Packed 273 r0273Den 0 2708 3548 := @join r0273Packed 273 r0273Den 0 1536 1172 2137 1411 r0273S0N1536 r0273S1536N1172
theorem r0273 : (∑ j : Row, |coeff 273 j|) ≤ 8/10^11 :=
  close_row 273 (p:=r0273Packed) (d:=r0273Den) (b:=3548) r0273Bits r0273Scale (by decide) r0273S0N2708
#print axioms r0273
end HopfSpec.MixedReport.FrozenRows.RowBatch
