import Round2uBatch1434P0
import Round2uBatch1434P1
import Round2uBatch1434P2
import Round2uBatch1434P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1434S0N1536 : Budget r1434Packed 1434 r1434Den 0 1536 451 := @join r1434Packed 1434 r1434Den 0 768 768 48 403 r1434Part0 r1434Part1
private theorem r1434S1536N1172 : Budget r1434Packed 1434 r1434Den 1536 1172 2484 := @join r1434Packed 1434 r1434Den 1536 768 404 2459 25 r1434Part2 r1434Part3
private theorem r1434S0N2708 : Budget r1434Packed 1434 r1434Den 0 2708 2935 := @join r1434Packed 1434 r1434Den 0 1536 1172 451 2484 r1434S0N1536 r1434S1536N1172
theorem r1434 : (∑ j : Row, |coeff 1434 j|) ≤ 8/10^11 :=
  close_row 1434 (p:=r1434Packed) (d:=r1434Den) (b:=2935) r1434Bits r1434Scale (by decide) r1434S0N2708
#print axioms r1434
end HopfSpec.MixedReport.FrozenRows.RowBatch
