import Round2uBatch1109P0
import Round2uBatch1109P1
import Round2uBatch1109P2
import Round2uBatch1109P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1109S0N1536 : Budget r1109Packed 1109 r1109Den 0 1536 975 := @join r1109Packed 1109 r1109Den 0 768 768 48 927 r1109Part0 r1109Part1
private theorem r1109S1536N1172 : Budget r1109Packed 1109 r1109Den 1536 1172 1373 := @join r1109Packed 1109 r1109Den 1536 768 404 1348 25 r1109Part2 r1109Part3
private theorem r1109S0N2708 : Budget r1109Packed 1109 r1109Den 0 2708 2348 := @join r1109Packed 1109 r1109Den 0 1536 1172 975 1373 r1109S0N1536 r1109S1536N1172
theorem r1109 : (∑ j : Row, |coeff 1109 j|) ≤ 8/10^11 :=
  close_row 1109 (p:=r1109Packed) (d:=r1109Den) (b:=2348) r1109Bits r1109Scale (by decide) r1109S0N2708
#print axioms r1109
end HopfSpec.MixedReport.FrozenRows.RowBatch
