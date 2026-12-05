import Round2uBatch1956P0
import Round2uBatch1956P1
import Round2uBatch1956P2
import Round2uBatch1956P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1956S0N1536 : Budget r1956Packed 1956 r1956Den 0 1536 96 := @join r1956Packed 1956 r1956Den 0 768 768 48 48 r1956Part0 r1956Part1
private theorem r1956S1536N1172 : Budget r1956Packed 1956 r1956Den 1536 1172 294 := @join r1956Packed 1956 r1956Den 1536 768 404 269 25 r1956Part2 r1956Part3
private theorem r1956S0N2708 : Budget r1956Packed 1956 r1956Den 0 2708 390 := @join r1956Packed 1956 r1956Den 0 1536 1172 96 294 r1956S0N1536 r1956S1536N1172
theorem r1956 : (∑ j : Row, |coeff 1956 j|) ≤ 8/10^11 :=
  close_row 1956 (p:=r1956Packed) (d:=r1956Den) (b:=390) r1956Bits r1956Scale (by decide) r1956S0N2708
#print axioms r1956
end HopfSpec.MixedReport.FrozenRows.RowBatch
