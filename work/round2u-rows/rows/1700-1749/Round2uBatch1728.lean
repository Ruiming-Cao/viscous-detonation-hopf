import Round2uBatch1728P0
import Round2uBatch1728P1
import Round2uBatch1728P2
import Round2uBatch1728P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1728S0N1536 : Budget r1728Packed 1728 r1728Den 0 1536 96 := @join r1728Packed 1728 r1728Den 0 768 768 48 48 r1728Part0 r1728Part1
private theorem r1728S1536N1172 : Budget r1728Packed 1728 r1728Den 1536 1172 469 := @join r1728Packed 1728 r1728Den 1536 768 404 444 25 r1728Part2 r1728Part3
private theorem r1728S0N2708 : Budget r1728Packed 1728 r1728Den 0 2708 565 := @join r1728Packed 1728 r1728Den 0 1536 1172 96 469 r1728S0N1536 r1728S1536N1172
theorem r1728 : (∑ j : Row, |coeff 1728 j|) ≤ 8/10^11 :=
  close_row 1728 (p:=r1728Packed) (d:=r1728Den) (b:=565) r1728Bits r1728Scale (by decide) r1728S0N2708
#print axioms r1728
end HopfSpec.MixedReport.FrozenRows.RowBatch
