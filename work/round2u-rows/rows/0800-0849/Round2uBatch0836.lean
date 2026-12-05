import Round2uBatch0836P0
import Round2uBatch0836P1
import Round2uBatch0836P2
import Round2uBatch0836P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0836S0N1536 : Budget r0836Packed 836 r0836Den 0 1536 611 := @join r0836Packed 836 r0836Den 0 768 768 48 563 r0836Part0 r0836Part1
private theorem r0836S1536N1172 : Budget r0836Packed 836 r0836Den 1536 1172 659 := @join r0836Packed 836 r0836Den 1536 768 404 634 25 r0836Part2 r0836Part3
private theorem r0836S0N2708 : Budget r0836Packed 836 r0836Den 0 2708 1270 := @join r0836Packed 836 r0836Den 0 1536 1172 611 659 r0836S0N1536 r0836S1536N1172
theorem r0836 : (∑ j : Row, |coeff 836 j|) ≤ 8/10^11 :=
  close_row 836 (p:=r0836Packed) (d:=r0836Den) (b:=1270) r0836Bits r0836Scale (by decide) r0836S0N2708
#print axioms r0836
end HopfSpec.MixedReport.FrozenRows.RowBatch
