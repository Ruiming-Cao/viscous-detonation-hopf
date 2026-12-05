import Round2uBatch1396P0
import Round2uBatch1396P1
import Round2uBatch1396P2
import Round2uBatch1396P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1396S0N1536 : Budget r1396Packed 1396 r1396Den 0 1536 197 := @join r1396Packed 1396 r1396Den 0 768 768 48 149 r1396Part0 r1396Part1
private theorem r1396S1536N1172 : Budget r1396Packed 1396 r1396Den 1536 1172 616 := @join r1396Packed 1396 r1396Den 1536 768 404 591 25 r1396Part2 r1396Part3
private theorem r1396S0N2708 : Budget r1396Packed 1396 r1396Den 0 2708 813 := @join r1396Packed 1396 r1396Den 0 1536 1172 197 616 r1396S0N1536 r1396S1536N1172
theorem r1396 : (∑ j : Row, |coeff 1396 j|) ≤ 8/10^11 :=
  close_row 1396 (p:=r1396Packed) (d:=r1396Den) (b:=813) r1396Bits r1396Scale (by decide) r1396S0N2708
#print axioms r1396
end HopfSpec.MixedReport.FrozenRows.RowBatch
