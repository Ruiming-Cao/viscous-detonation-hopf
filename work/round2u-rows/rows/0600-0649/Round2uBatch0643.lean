import Round2uBatch0643P0
import Round2uBatch0643P1
import Round2uBatch0643P2
import Round2uBatch0643P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0643S0N1536 : Budget r0643Packed 643 r0643Den 0 1536 977 := @join r0643Packed 643 r0643Den 0 768 768 207 770 r0643Part0 r0643Part1
private theorem r0643S1536N1172 : Budget r0643Packed 643 r0643Den 1536 1172 820 := @join r0643Packed 643 r0643Den 1536 768 404 795 25 r0643Part2 r0643Part3
private theorem r0643S0N2708 : Budget r0643Packed 643 r0643Den 0 2708 1797 := @join r0643Packed 643 r0643Den 0 1536 1172 977 820 r0643S0N1536 r0643S1536N1172
theorem r0643 : (∑ j : Row, |coeff 643 j|) ≤ 8/10^11 :=
  close_row 643 (p:=r0643Packed) (d:=r0643Den) (b:=1797) r0643Bits r0643Scale (by decide) r0643S0N2708
#print axioms r0643
end HopfSpec.MixedReport.FrozenRows.RowBatch
