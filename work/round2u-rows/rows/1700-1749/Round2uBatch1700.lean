import Round2uBatch1700P0
import Round2uBatch1700P1
import Round2uBatch1700P2
import Round2uBatch1700P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1700S0N1536 : Budget r1700Packed 1700 r1700Den 0 1536 96 := @join r1700Packed 1700 r1700Den 0 768 768 48 48 r1700Part0 r1700Part1
private theorem r1700S1536N1172 : Budget r1700Packed 1700 r1700Den 1536 1172 435 := @join r1700Packed 1700 r1700Den 1536 768 404 410 25 r1700Part2 r1700Part3
private theorem r1700S0N2708 : Budget r1700Packed 1700 r1700Den 0 2708 531 := @join r1700Packed 1700 r1700Den 0 1536 1172 96 435 r1700S0N1536 r1700S1536N1172
theorem r1700 : (∑ j : Row, |coeff 1700 j|) ≤ 8/10^11 :=
  close_row 1700 (p:=r1700Packed) (d:=r1700Den) (b:=531) r1700Bits r1700Scale (by decide) r1700S0N2708
#print axioms r1700
end HopfSpec.MixedReport.FrozenRows.RowBatch
