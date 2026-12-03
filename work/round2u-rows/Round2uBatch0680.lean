import Round2uBatch0680P0
import Round2uBatch0680P1
import Round2uBatch0680P2
import Round2uBatch0680P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0680S0N1536 : Budget r0680Packed 680 r0680Den 0 1536 706 := @join r0680Packed 680 r0680Den 0 768 768 109 597 r0680Part0 r0680Part1
private theorem r0680S1536N1172 : Budget r0680Packed 680 r0680Den 1536 1172 593 := @join r0680Packed 680 r0680Den 1536 768 404 568 25 r0680Part2 r0680Part3
private theorem r0680S0N2708 : Budget r0680Packed 680 r0680Den 0 2708 1299 := @join r0680Packed 680 r0680Den 0 1536 1172 706 593 r0680S0N1536 r0680S1536N1172
theorem r0680 : (∑ j : Row, |coeff 680 j|) ≤ 8/10^11 :=
  close_row 680 (p:=r0680Packed) (d:=r0680Den) (b:=1299) r0680Bits r0680Scale (by decide) r0680S0N2708
#print axioms r0680
end HopfSpec.MixedReport.FrozenRows.RowBatch
