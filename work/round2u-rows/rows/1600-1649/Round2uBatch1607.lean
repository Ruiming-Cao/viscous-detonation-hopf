import Round2uBatch1607P0
import Round2uBatch1607P1
import Round2uBatch1607P2
import Round2uBatch1607P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1607S0N1536 : Budget r1607Packed 1607 r1607Den 0 1536 96 := @join r1607Packed 1607 r1607Den 0 768 768 48 48 r1607Part0 r1607Part1
private theorem r1607S1536N1172 : Budget r1607Packed 1607 r1607Den 1536 1172 736 := @join r1607Packed 1607 r1607Den 1536 768 404 711 25 r1607Part2 r1607Part3
private theorem r1607S0N2708 : Budget r1607Packed 1607 r1607Den 0 2708 832 := @join r1607Packed 1607 r1607Den 0 1536 1172 96 736 r1607S0N1536 r1607S1536N1172
theorem r1607 : (∑ j : Row, |coeff 1607 j|) ≤ 8/10^11 :=
  close_row 1607 (p:=r1607Packed) (d:=r1607Den) (b:=832) r1607Bits r1607Scale (by decide) r1607S0N2708
#print axioms r1607
end HopfSpec.MixedReport.FrozenRows.RowBatch
