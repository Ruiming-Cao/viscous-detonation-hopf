import Round2uBatch1832P0
import Round2uBatch1832P1
import Round2uBatch1832P2
import Round2uBatch1832P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1832S0N1536 : Budget r1832Packed 1832 r1832Den 0 1536 96 := @join r1832Packed 1832 r1832Den 0 768 768 48 48 r1832Part0 r1832Part1
private theorem r1832S1536N1172 : Budget r1832Packed 1832 r1832Den 1536 1172 358 := @join r1832Packed 1832 r1832Den 1536 768 404 333 25 r1832Part2 r1832Part3
private theorem r1832S0N2708 : Budget r1832Packed 1832 r1832Den 0 2708 454 := @join r1832Packed 1832 r1832Den 0 1536 1172 96 358 r1832S0N1536 r1832S1536N1172
theorem r1832 : (∑ j : Row, |coeff 1832 j|) ≤ 8/10^11 :=
  close_row 1832 (p:=r1832Packed) (d:=r1832Den) (b:=454) r1832Bits r1832Scale (by decide) r1832S0N2708
#print axioms r1832
end HopfSpec.MixedReport.FrozenRows.RowBatch
