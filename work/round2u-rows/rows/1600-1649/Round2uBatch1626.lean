import Round2uBatch1626P0
import Round2uBatch1626P1
import Round2uBatch1626P2
import Round2uBatch1626P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1626S0N1536 : Budget r1626Packed 1626 r1626Den 0 1536 96 := @join r1626Packed 1626 r1626Den 0 768 768 48 48 r1626Part0 r1626Part1
private theorem r1626S1536N1172 : Budget r1626Packed 1626 r1626Den 1536 1172 2034 := @join r1626Packed 1626 r1626Den 1536 768 404 2008 26 r1626Part2 r1626Part3
private theorem r1626S0N2708 : Budget r1626Packed 1626 r1626Den 0 2708 2130 := @join r1626Packed 1626 r1626Den 0 1536 1172 96 2034 r1626S0N1536 r1626S1536N1172
theorem r1626 : (∑ j : Row, |coeff 1626 j|) ≤ 8/10^11 :=
  close_row 1626 (p:=r1626Packed) (d:=r1626Den) (b:=2130) r1626Bits r1626Scale (by decide) r1626S0N2708
#print axioms r1626
end HopfSpec.MixedReport.FrozenRows.RowBatch
