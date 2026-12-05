import Round2uBatch0802P0
import Round2uBatch0802P1
import Round2uBatch0802P2
import Round2uBatch0802P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0802S0N1536 : Budget r0802Packed 802 r0802Den 0 1536 2289 := @join r0802Packed 802 r0802Den 0 768 768 48 2241 r0802Part0 r0802Part1
private theorem r0802S1536N1172 : Budget r0802Packed 802 r0802Den 1536 1172 2434 := @join r0802Packed 802 r0802Den 1536 768 404 2409 25 r0802Part2 r0802Part3
private theorem r0802S0N2708 : Budget r0802Packed 802 r0802Den 0 2708 4723 := @join r0802Packed 802 r0802Den 0 1536 1172 2289 2434 r0802S0N1536 r0802S1536N1172
theorem r0802 : (∑ j : Row, |coeff 802 j|) ≤ 8/10^11 :=
  close_row 802 (p:=r0802Packed) (d:=r0802Den) (b:=4723) r0802Bits r0802Scale (by decide) r0802S0N2708
#print axioms r0802
end HopfSpec.MixedReport.FrozenRows.RowBatch
