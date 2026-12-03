import Round2uBatch0227P0
import Round2uBatch0227P1
import Round2uBatch0227P2
import Round2uBatch0227P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0227S0N1536 : Budget r0227Packed 227 r0227Den 0 1536 1317 := @join r0227Packed 227 r0227Den 0 768 768 576 741 r0227Part0 r0227Part1
private theorem r0227S1536N1172 : Budget r0227Packed 227 r0227Den 1536 1172 794 := @join r0227Packed 227 r0227Den 1536 768 404 769 25 r0227Part2 r0227Part3
private theorem r0227S0N2708 : Budget r0227Packed 227 r0227Den 0 2708 2111 := @join r0227Packed 227 r0227Den 0 1536 1172 1317 794 r0227S0N1536 r0227S1536N1172
theorem r0227 : (∑ j : Row, |coeff 227 j|) ≤ 8/10^11 :=
  close_row 227 (p:=r0227Packed) (d:=r0227Den) (b:=2111) r0227Bits r0227Scale (by decide) r0227S0N2708
#print axioms r0227
end HopfSpec.MixedReport.FrozenRows.RowBatch
