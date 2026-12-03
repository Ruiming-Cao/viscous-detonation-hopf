import Round2uBatch0113P0
import Round2uBatch0113P1
import Round2uBatch0113P2
import Round2uBatch0113P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0113S0N1536 : Budget r0113Packed 113 r0113Den 0 1536 2390 := @join r0113Packed 113 r0113Den 0 768 768 1090 1300 r0113Part0 r0113Part1
private theorem r0113S1536N1172 : Budget r0113Packed 113 r0113Den 1536 1172 1374 := @join r0113Packed 113 r0113Den 1536 768 404 1349 25 r0113Part2 r0113Part3
private theorem r0113S0N2708 : Budget r0113Packed 113 r0113Den 0 2708 3764 := @join r0113Packed 113 r0113Den 0 1536 1172 2390 1374 r0113S0N1536 r0113S1536N1172
theorem r0113 : (∑ j : Row, |coeff 113 j|) ≤ 8/10^11 :=
  close_row 113 (p:=r0113Packed) (d:=r0113Den) (b:=3764) r0113Bits r0113Scale (by decide) r0113S0N2708
#print axioms r0113
end HopfSpec.MixedReport.FrozenRows.RowBatch
