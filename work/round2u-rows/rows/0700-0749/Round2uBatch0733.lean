import Round2uBatch0733P0
import Round2uBatch0733P1
import Round2uBatch0733P2
import Round2uBatch0733P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0733S0N1536 : Budget r0733Packed 733 r0733Den 0 1536 1515 := @join r0733Packed 733 r0733Den 0 768 768 126 1389 r0733Part0 r0733Part1
private theorem r0733S1536N1172 : Budget r0733Packed 733 r0733Den 1536 1172 1431 := @join r0733Packed 733 r0733Den 1536 768 404 1406 25 r0733Part2 r0733Part3
private theorem r0733S0N2708 : Budget r0733Packed 733 r0733Den 0 2708 2946 := @join r0733Packed 733 r0733Den 0 1536 1172 1515 1431 r0733S0N1536 r0733S1536N1172
theorem r0733 : (∑ j : Row, |coeff 733 j|) ≤ 8/10^11 :=
  close_row 733 (p:=r0733Packed) (d:=r0733Den) (b:=2946) r0733Bits r0733Scale (by decide) r0733S0N2708
#print axioms r0733
end HopfSpec.MixedReport.FrozenRows.RowBatch
