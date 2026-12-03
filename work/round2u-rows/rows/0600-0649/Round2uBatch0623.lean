import Round2uBatch0623P0
import Round2uBatch0623P1
import Round2uBatch0623P2
import Round2uBatch0623P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0623S0N1536 : Budget r0623Packed 623 r0623Den 0 1536 964 := @join r0623Packed 623 r0623Den 0 768 768 225 739 r0623Part0 r0623Part1
private theorem r0623S1536N1172 : Budget r0623Packed 623 r0623Den 1536 1172 763 := @join r0623Packed 623 r0623Den 1536 768 404 738 25 r0623Part2 r0623Part3
private theorem r0623S0N2708 : Budget r0623Packed 623 r0623Den 0 2708 1727 := @join r0623Packed 623 r0623Den 0 1536 1172 964 763 r0623S0N1536 r0623S1536N1172
theorem r0623 : (∑ j : Row, |coeff 623 j|) ≤ 8/10^11 :=
  close_row 623 (p:=r0623Packed) (d:=r0623Den) (b:=1727) r0623Bits r0623Scale (by decide) r0623S0N2708
#print axioms r0623
end HopfSpec.MixedReport.FrozenRows.RowBatch
