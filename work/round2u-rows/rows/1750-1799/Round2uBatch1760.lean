import Round2uBatch1760P0
import Round2uBatch1760P1
import Round2uBatch1760P2
import Round2uBatch1760P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1760S0N1536 : Budget r1760Packed 1760 r1760Den 0 1536 96 := @join r1760Packed 1760 r1760Den 0 768 768 48 48 r1760Part0 r1760Part1
private theorem r1760S1536N1172 : Budget r1760Packed 1760 r1760Den 1536 1172 423 := @join r1760Packed 1760 r1760Den 1536 768 404 398 25 r1760Part2 r1760Part3
private theorem r1760S0N2708 : Budget r1760Packed 1760 r1760Den 0 2708 519 := @join r1760Packed 1760 r1760Den 0 1536 1172 96 423 r1760S0N1536 r1760S1536N1172
theorem r1760 : (∑ j : Row, |coeff 1760 j|) ≤ 8/10^11 :=
  close_row 1760 (p:=r1760Packed) (d:=r1760Den) (b:=519) r1760Bits r1760Scale (by decide) r1760S0N2708
#print axioms r1760
end HopfSpec.MixedReport.FrozenRows.RowBatch
