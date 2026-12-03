import Round2uBatch0486P0
import Round2uBatch0486P1
import Round2uBatch0486P2
import Round2uBatch0486P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0486S0N1536 : Budget r0486Packed 486 r0486Den 0 1536 3366 := @join r0486Packed 486 r0486Den 0 768 768 889 2477 r0486Part0 r0486Part1
private theorem r0486S1536N1172 : Budget r0486Packed 486 r0486Den 1536 1172 2334 := @join r0486Packed 486 r0486Den 1536 768 404 2308 26 r0486Part2 r0486Part3
private theorem r0486S0N2708 : Budget r0486Packed 486 r0486Den 0 2708 5700 := @join r0486Packed 486 r0486Den 0 1536 1172 3366 2334 r0486S0N1536 r0486S1536N1172
theorem r0486 : (∑ j : Row, |coeff 486 j|) ≤ 8/10^11 :=
  close_row 486 (p:=r0486Packed) (d:=r0486Den) (b:=5700) r0486Bits r0486Scale (by decide) r0486S0N2708
#print axioms r0486
end HopfSpec.MixedReport.FrozenRows.RowBatch
