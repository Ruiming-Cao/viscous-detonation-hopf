import Round2uBatch0488P0
import Round2uBatch0488P1
import Round2uBatch0488P2
import Round2uBatch0488P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0488S0N1536 : Budget r0488Packed 488 r0488Den 0 1536 794 := @join r0488Packed 488 r0488Den 0 768 768 235 559 r0488Part0 r0488Part1
private theorem r0488S1536N1172 : Budget r0488Packed 488 r0488Den 1536 1172 580 := @join r0488Packed 488 r0488Den 1536 768 404 555 25 r0488Part2 r0488Part3
private theorem r0488S0N2708 : Budget r0488Packed 488 r0488Den 0 2708 1374 := @join r0488Packed 488 r0488Den 0 1536 1172 794 580 r0488S0N1536 r0488S1536N1172
theorem r0488 : (∑ j : Row, |coeff 488 j|) ≤ 8/10^11 :=
  close_row 488 (p:=r0488Packed) (d:=r0488Den) (b:=1374) r0488Bits r0488Scale (by decide) r0488S0N2708
#print axioms r0488
end HopfSpec.MixedReport.FrozenRows.RowBatch
