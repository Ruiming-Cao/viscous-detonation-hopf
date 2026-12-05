import Round2uBatch1410P0
import Round2uBatch1410P1
import Round2uBatch1410P2
import Round2uBatch1410P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1410S0N1536 : Budget r1410Packed 1410 r1410Den 0 1536 518 := @join r1410Packed 1410 r1410Den 0 768 768 48 470 r1410Part0 r1410Part1
private theorem r1410S1536N1172 : Budget r1410Packed 1410 r1410Den 1536 1172 2219 := @join r1410Packed 1410 r1410Den 1536 768 404 2194 25 r1410Part2 r1410Part3
private theorem r1410S0N2708 : Budget r1410Packed 1410 r1410Den 0 2708 2737 := @join r1410Packed 1410 r1410Den 0 1536 1172 518 2219 r1410S0N1536 r1410S1536N1172
theorem r1410 : (∑ j : Row, |coeff 1410 j|) ≤ 8/10^11 :=
  close_row 1410 (p:=r1410Packed) (d:=r1410Den) (b:=2737) r1410Bits r1410Scale (by decide) r1410S0N2708
#print axioms r1410
end HopfSpec.MixedReport.FrozenRows.RowBatch
