import Round2uBatch1969P0
import Round2uBatch1969P1
import Round2uBatch1969P2
import Round2uBatch1969P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1969S0N1536 : Budget r1969Packed 1969 r1969Den 0 1536 96 := @join r1969Packed 1969 r1969Den 0 768 768 48 48 r1969Part0 r1969Part1
private theorem r1969S1536N1172 : Budget r1969Packed 1969 r1969Den 1536 1172 542 := @join r1969Packed 1969 r1969Den 1536 768 404 517 25 r1969Part2 r1969Part3
private theorem r1969S0N2708 : Budget r1969Packed 1969 r1969Den 0 2708 638 := @join r1969Packed 1969 r1969Den 0 1536 1172 96 542 r1969S0N1536 r1969S1536N1172
theorem r1969 : (∑ j : Row, |coeff 1969 j|) ≤ 8/10^11 :=
  close_row 1969 (p:=r1969Packed) (d:=r1969Den) (b:=638) r1969Bits r1969Scale (by decide) r1969S0N2708
#print axioms r1969
end HopfSpec.MixedReport.FrozenRows.RowBatch
