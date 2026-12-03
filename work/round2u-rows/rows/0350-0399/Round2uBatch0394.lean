import Round2uBatch0394P0
import Round2uBatch0394P1
import Round2uBatch0394P2
import Round2uBatch0394P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0394S0N1536 : Budget r0394Packed 394 r0394Den 0 1536 3563 := @join r0394Packed 394 r0394Den 0 768 768 1170 2393 r0394Part0 r0394Part1
private theorem r0394S1536N1172 : Budget r0394Packed 394 r0394Den 1536 1172 2301 := @join r0394Packed 394 r0394Den 1536 768 404 2276 25 r0394Part2 r0394Part3
private theorem r0394S0N2708 : Budget r0394Packed 394 r0394Den 0 2708 5864 := @join r0394Packed 394 r0394Den 0 1536 1172 3563 2301 r0394S0N1536 r0394S1536N1172
theorem r0394 : (∑ j : Row, |coeff 394 j|) ≤ 8/10^11 :=
  close_row 394 (p:=r0394Packed) (d:=r0394Den) (b:=5864) r0394Bits r0394Scale (by decide) r0394S0N2708
#print axioms r0394
end HopfSpec.MixedReport.FrozenRows.RowBatch
