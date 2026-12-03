import Round2uBatch0340P0
import Round2uBatch0340P1
import Round2uBatch0340P2
import Round2uBatch0340P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0340S0N1536 : Budget r0340Packed 340 r0340Den 0 1536 892 := @join r0340Packed 340 r0340Den 0 768 768 327 565 r0340Part0 r0340Part1
private theorem r0340S1536N1172 : Budget r0340Packed 340 r0340Den 1536 1172 627 := @join r0340Packed 340 r0340Den 1536 768 404 602 25 r0340Part2 r0340Part3
private theorem r0340S0N2708 : Budget r0340Packed 340 r0340Den 0 2708 1519 := @join r0340Packed 340 r0340Den 0 1536 1172 892 627 r0340S0N1536 r0340S1536N1172
theorem r0340 : (∑ j : Row, |coeff 340 j|) ≤ 8/10^11 :=
  close_row 340 (p:=r0340Packed) (d:=r0340Den) (b:=1519) r0340Bits r0340Scale (by decide) r0340S0N2708
#print axioms r0340
end HopfSpec.MixedReport.FrozenRows.RowBatch
