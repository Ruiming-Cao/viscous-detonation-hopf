import Round2uBatch2113P0
import Round2uBatch2113P1
import Round2uBatch2113P2
import Round2uBatch2113P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2113S0N1536 : Budget r2113Packed 2113 r2113Den 0 1536 96 := @join r2113Packed 2113 r2113Den 0 768 768 48 48 r2113Part0 r2113Part1
private theorem r2113S1536N1172 : Budget r2113Packed 2113 r2113Den 1536 1172 244 := @join r2113Packed 2113 r2113Den 1536 768 404 219 25 r2113Part2 r2113Part3
private theorem r2113S0N2708 : Budget r2113Packed 2113 r2113Den 0 2708 340 := @join r2113Packed 2113 r2113Den 0 1536 1172 96 244 r2113S0N1536 r2113S1536N1172
theorem r2113 : (∑ j : Row, |coeff 2113 j|) ≤ 8/10^11 :=
  close_row 2113 (p:=r2113Packed) (d:=r2113Den) (b:=340) r2113Bits r2113Scale (by decide) r2113S0N2708
#print axioms r2113
end HopfSpec.MixedReport.FrozenRows.RowBatch
