import Round2uBatch1368P0
import Round2uBatch1368P1
import Round2uBatch1368P2
import Round2uBatch1368P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1368S0N1536 : Budget r1368Packed 1368 r1368Den 0 1536 232 := @join r1368Packed 1368 r1368Den 0 768 768 48 184 r1368Part0 r1368Part1
private theorem r1368S1536N1172 : Budget r1368Packed 1368 r1368Den 1536 1172 629 := @join r1368Packed 1368 r1368Den 1536 768 404 604 25 r1368Part2 r1368Part3
private theorem r1368S0N2708 : Budget r1368Packed 1368 r1368Den 0 2708 861 := @join r1368Packed 1368 r1368Den 0 1536 1172 232 629 r1368S0N1536 r1368S1536N1172
theorem r1368 : (∑ j : Row, |coeff 1368 j|) ≤ 8/10^11 :=
  close_row 1368 (p:=r1368Packed) (d:=r1368Den) (b:=861) r1368Bits r1368Scale (by decide) r1368S0N2708
#print axioms r1368
end HopfSpec.MixedReport.FrozenRows.RowBatch
