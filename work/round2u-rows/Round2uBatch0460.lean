import Round2uBatch0460P0
import Round2uBatch0460P1
import Round2uBatch0460P2
import Round2uBatch0460P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0460S0N1536 : Budget r0460Packed 460 r0460Den 0 1536 821 := @join r0460Packed 460 r0460Den 0 768 768 251 570 r0460Part0 r0460Part1
private theorem r0460S1536N1172 : Budget r0460Packed 460 r0460Den 1536 1172 599 := @join r0460Packed 460 r0460Den 1536 768 404 574 25 r0460Part2 r0460Part3
private theorem r0460S0N2708 : Budget r0460Packed 460 r0460Den 0 2708 1420 := @join r0460Packed 460 r0460Den 0 1536 1172 821 599 r0460S0N1536 r0460S1536N1172
theorem r0460 : (∑ j : Row, |coeff 460 j|) ≤ 8/10^11 :=
  close_row 460 (p:=r0460Packed) (d:=r0460Den) (b:=1420) r0460Bits r0460Scale (by decide) r0460S0N2708
#print axioms r0460
end HopfSpec.MixedReport.FrozenRows.RowBatch
