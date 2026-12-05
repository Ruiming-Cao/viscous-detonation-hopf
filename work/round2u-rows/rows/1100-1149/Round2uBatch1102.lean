import Round2uBatch1102P0
import Round2uBatch1102P1
import Round2uBatch1102P2
import Round2uBatch1102P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1102S0N1536 : Budget r1102Packed 1102 r1102Den 0 1536 1514 := @join r1102Packed 1102 r1102Den 0 768 768 48 1466 r1102Part0 r1102Part1
private theorem r1102S1536N1172 : Budget r1102Packed 1102 r1102Den 1536 1172 2326 := @join r1102Packed 1102 r1102Den 1536 768 404 2299 27 r1102Part2 r1102Part3
private theorem r1102S0N2708 : Budget r1102Packed 1102 r1102Den 0 2708 3840 := @join r1102Packed 1102 r1102Den 0 1536 1172 1514 2326 r1102S0N1536 r1102S1536N1172
theorem r1102 : (∑ j : Row, |coeff 1102 j|) ≤ 8/10^11 :=
  close_row 1102 (p:=r1102Packed) (d:=r1102Den) (b:=3840) r1102Bits r1102Scale (by decide) r1102S0N2708
#print axioms r1102
end HopfSpec.MixedReport.FrozenRows.RowBatch
