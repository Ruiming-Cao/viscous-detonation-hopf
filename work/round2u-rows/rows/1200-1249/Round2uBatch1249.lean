import Round2uBatch1249P0
import Round2uBatch1249P1
import Round2uBatch1249P2
import Round2uBatch1249P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1249S0N1536 : Budget r1249Packed 1249 r1249Den 0 1536 647 := @join r1249Packed 1249 r1249Den 0 768 768 48 599 r1249Part0 r1249Part1
private theorem r1249S1536N1172 : Budget r1249Packed 1249 r1249Den 1536 1172 1368 := @join r1249Packed 1249 r1249Den 1536 768 404 1343 25 r1249Part2 r1249Part3
private theorem r1249S0N2708 : Budget r1249Packed 1249 r1249Den 0 2708 2015 := @join r1249Packed 1249 r1249Den 0 1536 1172 647 1368 r1249S0N1536 r1249S1536N1172
theorem r1249 : (∑ j : Row, |coeff 1249 j|) ≤ 8/10^11 :=
  close_row 1249 (p:=r1249Packed) (d:=r1249Den) (b:=2015) r1249Bits r1249Scale (by decide) r1249S0N2708
#print axioms r1249
end HopfSpec.MixedReport.FrozenRows.RowBatch
