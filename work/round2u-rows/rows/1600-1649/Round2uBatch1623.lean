import Round2uBatch1623P0
import Round2uBatch1623P1
import Round2uBatch1623P2
import Round2uBatch1623P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1623S0N1536 : Budget r1623Packed 1623 r1623Den 0 1536 96 := @join r1623Packed 1623 r1623Den 0 768 768 48 48 r1623Part0 r1623Part1
private theorem r1623S1536N1172 : Budget r1623Packed 1623 r1623Den 1536 1172 736 := @join r1623Packed 1623 r1623Den 1536 768 404 711 25 r1623Part2 r1623Part3
private theorem r1623S0N2708 : Budget r1623Packed 1623 r1623Den 0 2708 832 := @join r1623Packed 1623 r1623Den 0 1536 1172 96 736 r1623S0N1536 r1623S1536N1172
theorem r1623 : (∑ j : Row, |coeff 1623 j|) ≤ 8/10^11 :=
  close_row 1623 (p:=r1623Packed) (d:=r1623Den) (b:=832) r1623Bits r1623Scale (by decide) r1623S0N2708
#print axioms r1623
end HopfSpec.MixedReport.FrozenRows.RowBatch
