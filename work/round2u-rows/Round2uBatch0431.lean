import Round2uBatch0431P0
import Round2uBatch0431P1
import Round2uBatch0431P2
import Round2uBatch0431P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0431S0N1536 : Budget r0431Packed 431 r0431Den 0 1536 1175 := @join r0431Packed 431 r0431Den 0 768 768 394 781 r0431Part0 r0431Part1
private theorem r0431S1536N1172 : Budget r0431Packed 431 r0431Den 1536 1172 772 := @join r0431Packed 431 r0431Den 1536 768 404 747 25 r0431Part2 r0431Part3
private theorem r0431S0N2708 : Budget r0431Packed 431 r0431Den 0 2708 1947 := @join r0431Packed 431 r0431Den 0 1536 1172 1175 772 r0431S0N1536 r0431S1536N1172
theorem r0431 : (∑ j : Row, |coeff 431 j|) ≤ 8/10^11 :=
  close_row 431 (p:=r0431Packed) (d:=r0431Den) (b:=1947) r0431Bits r0431Scale (by decide) r0431S0N2708
#print axioms r0431
end HopfSpec.MixedReport.FrozenRows.RowBatch
