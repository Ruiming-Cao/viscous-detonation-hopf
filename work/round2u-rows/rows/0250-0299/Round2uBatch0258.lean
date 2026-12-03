import Round2uBatch0258P0
import Round2uBatch0258P1
import Round2uBatch0258P2
import Round2uBatch0258P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0258S0N1536 : Budget r0258Packed 258 r0258Den 0 1536 4095 := @join r0258Packed 258 r0258Den 0 768 768 1564 2531 r0258Part0 r0258Part1
private theorem r0258S1536N1172 : Budget r0258Packed 258 r0258Den 1536 1172 2255 := @join r0258Packed 258 r0258Den 1536 768 404 2229 26 r0258Part2 r0258Part3
private theorem r0258S0N2708 : Budget r0258Packed 258 r0258Den 0 2708 6350 := @join r0258Packed 258 r0258Den 0 1536 1172 4095 2255 r0258S0N1536 r0258S1536N1172
theorem r0258 : (∑ j : Row, |coeff 258 j|) ≤ 8/10^11 :=
  close_row 258 (p:=r0258Packed) (d:=r0258Den) (b:=6350) r0258Bits r0258Scale (by decide) r0258S0N2708
#print axioms r0258
end HopfSpec.MixedReport.FrozenRows.RowBatch
