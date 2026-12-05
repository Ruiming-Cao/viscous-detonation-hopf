import Round2uBatch1899P0
import Round2uBatch1899P1
import Round2uBatch1899P2
import Round2uBatch1899P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1899S0N1536 : Budget r1899Packed 1899 r1899Den 0 1536 96 := @join r1899Packed 1899 r1899Den 0 768 768 48 48 r1899Part0 r1899Part1
private theorem r1899S1536N1172 : Budget r1899Packed 1899 r1899Den 1536 1172 461 := @join r1899Packed 1899 r1899Den 1536 768 404 436 25 r1899Part2 r1899Part3
private theorem r1899S0N2708 : Budget r1899Packed 1899 r1899Den 0 2708 557 := @join r1899Packed 1899 r1899Den 0 1536 1172 96 461 r1899S0N1536 r1899S1536N1172
theorem r1899 : (∑ j : Row, |coeff 1899 j|) ≤ 8/10^11 :=
  close_row 1899 (p:=r1899Packed) (d:=r1899Den) (b:=557) r1899Bits r1899Scale (by decide) r1899S0N2708
#print axioms r1899
end HopfSpec.MixedReport.FrozenRows.RowBatch
