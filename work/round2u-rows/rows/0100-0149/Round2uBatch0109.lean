import Round2uBatch0109P0
import Round2uBatch0109P1
import Round2uBatch0109P2
import Round2uBatch0109P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0109S0N1536 : Budget r0109Packed 109 r0109Den 0 1536 2439 := @join r0109Packed 109 r0109Den 0 768 768 1097 1342 r0109Part0 r0109Part1
private theorem r0109S1536N1172 : Budget r0109Packed 109 r0109Den 1536 1172 1420 := @join r0109Packed 109 r0109Den 1536 768 404 1395 25 r0109Part2 r0109Part3
private theorem r0109S0N2708 : Budget r0109Packed 109 r0109Den 0 2708 3859 := @join r0109Packed 109 r0109Den 0 1536 1172 2439 1420 r0109S0N1536 r0109S1536N1172
theorem r0109 : (∑ j : Row, |coeff 109 j|) ≤ 8/10^11 :=
  close_row 109 (p:=r0109Packed) (d:=r0109Den) (b:=3859) r0109Bits r0109Scale (by decide) r0109S0N2708
#print axioms r0109
end HopfSpec.MixedReport.FrozenRows.RowBatch
