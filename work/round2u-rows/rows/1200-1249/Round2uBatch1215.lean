import Round2uBatch1215P0
import Round2uBatch1215P1
import Round2uBatch1215P2
import Round2uBatch1215P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1215S0N1536 : Budget r1215Packed 1215 r1215Den 0 1536 487 := @join r1215Packed 1215 r1215Den 0 768 768 48 439 r1215Part0 r1215Part1
private theorem r1215S1536N1172 : Budget r1215Packed 1215 r1215Den 1536 1172 774 := @join r1215Packed 1215 r1215Den 1536 768 404 749 25 r1215Part2 r1215Part3
private theorem r1215S0N2708 : Budget r1215Packed 1215 r1215Den 0 2708 1261 := @join r1215Packed 1215 r1215Den 0 1536 1172 487 774 r1215S0N1536 r1215S1536N1172
theorem r1215 : (∑ j : Row, |coeff 1215 j|) ≤ 8/10^11 :=
  close_row 1215 (p:=r1215Packed) (d:=r1215Den) (b:=1261) r1215Bits r1215Scale (by decide) r1215S0N2708
#print axioms r1215
end HopfSpec.MixedReport.FrozenRows.RowBatch
