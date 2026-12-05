import Round2uBatch1336P0
import Round2uBatch1336P1
import Round2uBatch1336P2
import Round2uBatch1336P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1336S0N1536 : Budget r1336Packed 1336 r1336Den 0 1536 254 := @join r1336Packed 1336 r1336Den 0 768 768 48 206 r1336Part0 r1336Part1
private theorem r1336S1536N1172 : Budget r1336Packed 1336 r1336Den 1536 1172 604 := @join r1336Packed 1336 r1336Den 1536 768 404 579 25 r1336Part2 r1336Part3
private theorem r1336S0N2708 : Budget r1336Packed 1336 r1336Den 0 2708 858 := @join r1336Packed 1336 r1336Den 0 1536 1172 254 604 r1336S0N1536 r1336S1536N1172
theorem r1336 : (∑ j : Row, |coeff 1336 j|) ≤ 8/10^11 :=
  close_row 1336 (p:=r1336Packed) (d:=r1336Den) (b:=858) r1336Bits r1336Scale (by decide) r1336S0N2708
#print axioms r1336
end HopfSpec.MixedReport.FrozenRows.RowBatch
