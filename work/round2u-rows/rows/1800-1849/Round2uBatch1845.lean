import Round2uBatch1845P0
import Round2uBatch1845P1
import Round2uBatch1845P2
import Round2uBatch1845P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1845S0N1536 : Budget r1845Packed 1845 r1845Den 0 1536 96 := @join r1845Packed 1845 r1845Den 0 768 768 48 48 r1845Part0 r1845Part1
private theorem r1845S1536N1172 : Budget r1845Packed 1845 r1845Den 1536 1172 773 := @join r1845Packed 1845 r1845Den 1536 768 404 748 25 r1845Part2 r1845Part3
private theorem r1845S0N2708 : Budget r1845Packed 1845 r1845Den 0 2708 869 := @join r1845Packed 1845 r1845Den 0 1536 1172 96 773 r1845S0N1536 r1845S1536N1172
theorem r1845 : (∑ j : Row, |coeff 1845 j|) ≤ 8/10^11 :=
  close_row 1845 (p:=r1845Packed) (d:=r1845Den) (b:=869) r1845Bits r1845Scale (by decide) r1845S0N2708
#print axioms r1845
end HopfSpec.MixedReport.FrozenRows.RowBatch
