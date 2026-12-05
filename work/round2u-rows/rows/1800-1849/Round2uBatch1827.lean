import Round2uBatch1827P0
import Round2uBatch1827P1
import Round2uBatch1827P2
import Round2uBatch1827P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1827S0N1536 : Budget r1827Packed 1827 r1827Den 0 1536 96 := @join r1827Packed 1827 r1827Den 0 768 768 48 48 r1827Part0 r1827Part1
private theorem r1827S1536N1172 : Budget r1827Packed 1827 r1827Den 1536 1172 514 := @join r1827Packed 1827 r1827Den 1536 768 404 489 25 r1827Part2 r1827Part3
private theorem r1827S0N2708 : Budget r1827Packed 1827 r1827Den 0 2708 610 := @join r1827Packed 1827 r1827Den 0 1536 1172 96 514 r1827S0N1536 r1827S1536N1172
theorem r1827 : (∑ j : Row, |coeff 1827 j|) ≤ 8/10^11 :=
  close_row 1827 (p:=r1827Packed) (d:=r1827Den) (b:=610) r1827Bits r1827Scale (by decide) r1827S0N2708
#print axioms r1827
end HopfSpec.MixedReport.FrozenRows.RowBatch
