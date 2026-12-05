import Round2uBatch1159P0
import Round2uBatch1159P1
import Round2uBatch1159P2
import Round2uBatch1159P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1159S0N1536 : Budget r1159Packed 1159 r1159Den 0 1536 537 := @join r1159Packed 1159 r1159Den 0 768 768 48 489 r1159Part0 r1159Part1
private theorem r1159S1536N1172 : Budget r1159Packed 1159 r1159Den 1536 1172 796 := @join r1159Packed 1159 r1159Den 1536 768 404 771 25 r1159Part2 r1159Part3
private theorem r1159S0N2708 : Budget r1159Packed 1159 r1159Den 0 2708 1333 := @join r1159Packed 1159 r1159Den 0 1536 1172 537 796 r1159S0N1536 r1159S1536N1172
theorem r1159 : (∑ j : Row, |coeff 1159 j|) ≤ 8/10^11 :=
  close_row 1159 (p:=r1159Packed) (d:=r1159Den) (b:=1333) r1159Bits r1159Scale (by decide) r1159S0N2708
#print axioms r1159
end HopfSpec.MixedReport.FrozenRows.RowBatch
