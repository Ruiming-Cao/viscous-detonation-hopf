import Round2uBatch0590P0
import Round2uBatch0590P1
import Round2uBatch0590P2
import Round2uBatch0590P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0590S0N1536 : Budget r0590Packed 590 r0590Den 0 1536 2997 := @join r0590Packed 590 r0590Den 0 768 768 588 2409 r0590Part0 r0590Part1
private theorem r0590S1536N1172 : Budget r0590Packed 590 r0590Den 1536 1172 2276 := @join r0590Packed 590 r0590Den 1536 768 404 2251 25 r0590Part2 r0590Part3
private theorem r0590S0N2708 : Budget r0590Packed 590 r0590Den 0 2708 5273 := @join r0590Packed 590 r0590Den 0 1536 1172 2997 2276 r0590S0N1536 r0590S1536N1172
theorem r0590 : (∑ j : Row, |coeff 590 j|) ≤ 8/10^11 :=
  close_row 590 (p:=r0590Packed) (d:=r0590Den) (b:=5273) r0590Bits r0590Scale (by decide) r0590S0N2708
#print axioms r0590
end HopfSpec.MixedReport.FrozenRows.RowBatch
