import Round2uBatch1131P0
import Round2uBatch1131P1
import Round2uBatch1131P2
import Round2uBatch1131P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1131S0N1536 : Budget r1131Packed 1131 r1131Den 0 1536 513 := @join r1131Packed 1131 r1131Den 0 768 768 48 465 r1131Part0 r1131Part1
private theorem r1131S1536N1172 : Budget r1131Packed 1131 r1131Den 1536 1172 849 := @join r1131Packed 1131 r1131Den 1536 768 404 824 25 r1131Part2 r1131Part3
private theorem r1131S0N2708 : Budget r1131Packed 1131 r1131Den 0 2708 1362 := @join r1131Packed 1131 r1131Den 0 1536 1172 513 849 r1131S0N1536 r1131S1536N1172
theorem r1131 : (∑ j : Row, |coeff 1131 j|) ≤ 8/10^11 :=
  close_row 1131 (p:=r1131Packed) (d:=r1131Den) (b:=1362) r1131Bits r1131Scale (by decide) r1131S0N2708
#print axioms r1131
end HopfSpec.MixedReport.FrozenRows.RowBatch
