import Round2uBatch0224P0
import Round2uBatch0224P1
import Round2uBatch0224P2
import Round2uBatch0224P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0224S0N1536 : Budget r0224Packed 224 r0224Den 0 1536 990 := @join r0224Packed 224 r0224Den 0 768 768 400 590 r0224Part0 r0224Part1
private theorem r0224S1536N1172 : Budget r0224Packed 224 r0224Den 1536 1172 638 := @join r0224Packed 224 r0224Den 1536 768 404 613 25 r0224Part2 r0224Part3
private theorem r0224S0N2708 : Budget r0224Packed 224 r0224Den 0 2708 1628 := @join r0224Packed 224 r0224Den 0 1536 1172 990 638 r0224S0N1536 r0224S1536N1172
theorem r0224 : (∑ j : Row, |coeff 224 j|) ≤ 8/10^11 :=
  close_row 224 (p:=r0224Packed) (d:=r0224Den) (b:=1628) r0224Bits r0224Scale (by decide) r0224S0N2708
#print axioms r0224
end HopfSpec.MixedReport.FrozenRows.RowBatch
