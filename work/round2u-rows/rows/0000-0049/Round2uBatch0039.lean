import Round2uBatch0039P0
import Round2uBatch0039P1
import Round2uBatch0039P2
import Round2uBatch0039P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0039S0N1536 : Budget r0039Packed 39 r0039Den 0 1536 1516 := @join r0039Packed 39 r0039Den 0 768 768 735 781 r0039Part0 r0039Part1
private theorem r0039S1536N1172 : Budget r0039Packed 39 r0039Den 1536 1172 774 := @join r0039Packed 39 r0039Den 1536 768 404 749 25 r0039Part2 r0039Part3
private theorem r0039S0N2708 : Budget r0039Packed 39 r0039Den 0 2708 2290 := @join r0039Packed 39 r0039Den 0 1536 1172 1516 774 r0039S0N1536 r0039S1536N1172
theorem r0039 : (∑ j : Row, |coeff 39 j|) ≤ 8/10^11 :=
  close_row 39 (p:=r0039Packed) (d:=r0039Den) (b:=2290) r0039Bits r0039Scale (by decide) r0039S0N2708
#print axioms r0039
end HopfSpec.MixedReport.FrozenRows.RowBatch
