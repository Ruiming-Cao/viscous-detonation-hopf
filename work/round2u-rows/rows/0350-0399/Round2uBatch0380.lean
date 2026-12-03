import Round2uBatch0380P0
import Round2uBatch0380P1
import Round2uBatch0380P2
import Round2uBatch0380P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0380S0N1536 : Budget r0380Packed 380 r0380Den 0 1536 860 := @join r0380Packed 380 r0380Den 0 768 768 303 557 r0380Part0 r0380Part1
private theorem r0380S1536N1172 : Budget r0380Packed 380 r0380Den 1536 1172 616 := @join r0380Packed 380 r0380Den 1536 768 404 591 25 r0380Part2 r0380Part3
private theorem r0380S0N2708 : Budget r0380Packed 380 r0380Den 0 2708 1476 := @join r0380Packed 380 r0380Den 0 1536 1172 860 616 r0380S0N1536 r0380S1536N1172
theorem r0380 : (∑ j : Row, |coeff 380 j|) ≤ 8/10^11 :=
  close_row 380 (p:=r0380Packed) (d:=r0380Den) (b:=1476) r0380Bits r0380Scale (by decide) r0380S0N2708
#print axioms r0380
end HopfSpec.MixedReport.FrozenRows.RowBatch
