import Round2uBatch0344P0
import Round2uBatch0344P1
import Round2uBatch0344P2
import Round2uBatch0344P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0344S0N1536 : Budget r0344Packed 344 r0344Den 0 1536 909 := @join r0344Packed 344 r0344Den 0 768 768 327 582 r0344Part0 r0344Part1
private theorem r0344S1536N1172 : Budget r0344Packed 344 r0344Den 1536 1172 589 := @join r0344Packed 344 r0344Den 1536 768 404 564 25 r0344Part2 r0344Part3
private theorem r0344S0N2708 : Budget r0344Packed 344 r0344Den 0 2708 1498 := @join r0344Packed 344 r0344Den 0 1536 1172 909 589 r0344S0N1536 r0344S1536N1172
theorem r0344 : (∑ j : Row, |coeff 344 j|) ≤ 8/10^11 :=
  close_row 344 (p:=r0344Packed) (d:=r0344Den) (b:=1498) r0344Bits r0344Scale (by decide) r0344S0N2708
#print axioms r0344
end HopfSpec.MixedReport.FrozenRows.RowBatch
