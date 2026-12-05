import Round2uBatch0918P0
import Round2uBatch0918P1
import Round2uBatch0918P2
import Round2uBatch0918P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0918S0N1536 : Budget r0918Packed 918 r0918Den 0 1536 1852 := @join r0918Packed 918 r0918Den 0 768 768 48 1804 r0918Part0 r0918Part1
private theorem r0918S1536N1172 : Budget r0918Packed 918 r0918Den 1536 1172 2385 := @join r0918Packed 918 r0918Den 1536 768 404 2359 26 r0918Part2 r0918Part3
private theorem r0918S0N2708 : Budget r0918Packed 918 r0918Den 0 2708 4237 := @join r0918Packed 918 r0918Den 0 1536 1172 1852 2385 r0918S0N1536 r0918S1536N1172
theorem r0918 : (∑ j : Row, |coeff 918 j|) ≤ 8/10^11 :=
  close_row 918 (p:=r0918Packed) (d:=r0918Den) (b:=4237) r0918Bits r0918Scale (by decide) r0918S0N2708
#print axioms r0918
end HopfSpec.MixedReport.FrozenRows.RowBatch
