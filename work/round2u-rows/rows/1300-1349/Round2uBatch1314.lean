import Round2uBatch1314P0
import Round2uBatch1314P1
import Round2uBatch1314P2
import Round2uBatch1314P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1314S0N1536 : Budget r1314Packed 1314 r1314Den 0 1536 769 := @join r1314Packed 1314 r1314Den 0 768 768 48 721 r1314Part0 r1314Part1
private theorem r1314S1536N1172 : Budget r1314Packed 1314 r1314Den 1536 1172 2484 := @join r1314Packed 1314 r1314Den 1536 768 404 2459 25 r1314Part2 r1314Part3
private theorem r1314S0N2708 : Budget r1314Packed 1314 r1314Den 0 2708 3253 := @join r1314Packed 1314 r1314Den 0 1536 1172 769 2484 r1314S0N1536 r1314S1536N1172
theorem r1314 : (∑ j : Row, |coeff 1314 j|) ≤ 8/10^11 :=
  close_row 1314 (p:=r1314Packed) (d:=r1314Den) (b:=3253) r1314Bits r1314Scale (by decide) r1314S0N2708
#print axioms r1314
end HopfSpec.MixedReport.FrozenRows.RowBatch
