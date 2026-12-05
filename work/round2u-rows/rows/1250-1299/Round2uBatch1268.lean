import Round2uBatch1268P0
import Round2uBatch1268P1
import Round2uBatch1268P2
import Round2uBatch1268P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1268S0N1536 : Budget r1268Packed 1268 r1268Den 0 1536 317 := @join r1268Packed 1268 r1268Den 0 768 768 48 269 r1268Part0 r1268Part1
private theorem r1268S1536N1172 : Budget r1268Packed 1268 r1268Den 1536 1172 630 := @join r1268Packed 1268 r1268Den 1536 768 404 605 25 r1268Part2 r1268Part3
private theorem r1268S0N2708 : Budget r1268Packed 1268 r1268Den 0 2708 947 := @join r1268Packed 1268 r1268Den 0 1536 1172 317 630 r1268S0N1536 r1268S1536N1172
theorem r1268 : (∑ j : Row, |coeff 1268 j|) ≤ 8/10^11 :=
  close_row 1268 (p:=r1268Packed) (d:=r1268Den) (b:=947) r1268Bits r1268Scale (by decide) r1268S0N2708
#print axioms r1268
end HopfSpec.MixedReport.FrozenRows.RowBatch
