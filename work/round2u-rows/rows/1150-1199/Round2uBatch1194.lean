import Round2uBatch1194P0
import Round2uBatch1194P1
import Round2uBatch1194P2
import Round2uBatch1194P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1194S0N1536 : Budget r1194Packed 1194 r1194Den 0 1536 1065 := @join r1194Packed 1194 r1194Den 0 768 768 48 1017 r1194Part0 r1194Part1
private theorem r1194S1536N1172 : Budget r1194Packed 1194 r1194Den 1536 1172 2414 := @join r1194Packed 1194 r1194Den 1536 768 404 2388 26 r1194Part2 r1194Part3
private theorem r1194S0N2708 : Budget r1194Packed 1194 r1194Den 0 2708 3479 := @join r1194Packed 1194 r1194Den 0 1536 1172 1065 2414 r1194S0N1536 r1194S1536N1172
theorem r1194 : (∑ j : Row, |coeff 1194 j|) ≤ 8/10^11 :=
  close_row 1194 (p:=r1194Packed) (d:=r1194Den) (b:=3479) r1194Bits r1194Scale (by decide) r1194S0N2708
#print axioms r1194
end HopfSpec.MixedReport.FrozenRows.RowBatch
