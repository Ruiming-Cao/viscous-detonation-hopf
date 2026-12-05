import Round2uBatch2273P0
import Round2uBatch2273P1
import Round2uBatch2273P2
import Round2uBatch2273P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2273S0N1536 : Budget r2273Packed 2273 r2273Den 0 1536 96 := @join r2273Packed 2273 r2273Den 0 768 768 48 48 r2273Part0 r2273Part1
private theorem r2273S1536N1172 : Budget r2273Packed 2273 r2273Den 1536 1172 210 := @join r2273Packed 2273 r2273Den 1536 768 404 127 83 r2273Part2 r2273Part3
private theorem r2273S0N2708 : Budget r2273Packed 2273 r2273Den 0 2708 306 := @join r2273Packed 2273 r2273Den 0 1536 1172 96 210 r2273S0N1536 r2273S1536N1172
theorem r2273 : (∑ j : Row, |coeff 2273 j|) ≤ 8/10^11 :=
  close_row 2273 (p:=r2273Packed) (d:=r2273Den) (b:=306) r2273Bits r2273Scale (by decide) r2273S0N2708
#print axioms r2273
end HopfSpec.MixedReport.FrozenRows.RowBatch
