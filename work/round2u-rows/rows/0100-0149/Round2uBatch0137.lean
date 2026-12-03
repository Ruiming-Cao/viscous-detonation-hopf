import Round2uBatch0137P0
import Round2uBatch0137P1
import Round2uBatch0137P2
import Round2uBatch0137P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0137S0N1536 : Budget r0137Packed 137 r0137Den 0 1536 2361 := @join r0137Packed 137 r0137Den 0 768 768 1064 1297 r0137Part0 r0137Part1
private theorem r0137S1536N1172 : Budget r0137Packed 137 r0137Den 1536 1172 1393 := @join r0137Packed 137 r0137Den 1536 768 404 1368 25 r0137Part2 r0137Part3
private theorem r0137S0N2708 : Budget r0137Packed 137 r0137Den 0 2708 3754 := @join r0137Packed 137 r0137Den 0 1536 1172 2361 1393 r0137S0N1536 r0137S1536N1172
theorem r0137 : (∑ j : Row, |coeff 137 j|) ≤ 8/10^11 :=
  close_row 137 (p:=r0137Packed) (d:=r0137Den) (b:=3754) r0137Bits r0137Scale (by decide) r0137S0N2708
#print axioms r0137
end HopfSpec.MixedReport.FrozenRows.RowBatch
