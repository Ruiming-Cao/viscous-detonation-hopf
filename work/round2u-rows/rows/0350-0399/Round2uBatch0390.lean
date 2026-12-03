import Round2uBatch0390P0
import Round2uBatch0390P1
import Round2uBatch0390P2
import Round2uBatch0390P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0390S0N1536 : Budget r0390Packed 390 r0390Den 0 1536 3500 := @join r0390Packed 390 r0390Den 0 768 768 1175 2325 r0390Part0 r0390Part1
private theorem r0390S1536N1172 : Budget r0390Packed 390 r0390Den 1536 1172 2304 := @join r0390Packed 390 r0390Den 1536 768 404 2278 26 r0390Part2 r0390Part3
private theorem r0390S0N2708 : Budget r0390Packed 390 r0390Den 0 2708 5804 := @join r0390Packed 390 r0390Den 0 1536 1172 3500 2304 r0390S0N1536 r0390S1536N1172
theorem r0390 : (∑ j : Row, |coeff 390 j|) ≤ 8/10^11 :=
  close_row 390 (p:=r0390Packed) (d:=r0390Den) (b:=5804) r0390Bits r0390Scale (by decide) r0390S0N2708
#print axioms r0390
end HopfSpec.MixedReport.FrozenRows.RowBatch
