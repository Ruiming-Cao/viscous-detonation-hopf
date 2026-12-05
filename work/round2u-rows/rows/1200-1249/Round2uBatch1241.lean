import Round2uBatch1241P0
import Round2uBatch1241P1
import Round2uBatch1241P2
import Round2uBatch1241P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1241S0N1536 : Budget r1241Packed 1241 r1241Den 0 1536 698 := @join r1241Packed 1241 r1241Den 0 768 768 48 650 r1241Part0 r1241Part1
private theorem r1241S1536N1172 : Budget r1241Packed 1241 r1241Den 1536 1172 1475 := @join r1241Packed 1241 r1241Den 1536 768 404 1450 25 r1241Part2 r1241Part3
private theorem r1241S0N2708 : Budget r1241Packed 1241 r1241Den 0 2708 2173 := @join r1241Packed 1241 r1241Den 0 1536 1172 698 1475 r1241S0N1536 r1241S1536N1172
theorem r1241 : (∑ j : Row, |coeff 1241 j|) ≤ 8/10^11 :=
  close_row 1241 (p:=r1241Packed) (d:=r1241Den) (b:=2173) r1241Bits r1241Scale (by decide) r1241S0N2708
#print axioms r1241
end HopfSpec.MixedReport.FrozenRows.RowBatch
