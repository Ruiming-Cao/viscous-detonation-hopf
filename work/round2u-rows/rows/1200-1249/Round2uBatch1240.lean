import Round2uBatch1240P0
import Round2uBatch1240P1
import Round2uBatch1240P2
import Round2uBatch1240P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1240S0N1536 : Budget r1240Packed 1240 r1240Den 0 1536 311 := @join r1240Packed 1240 r1240Den 0 768 768 48 263 r1240Part0 r1240Part1
private theorem r1240S1536N1172 : Budget r1240Packed 1240 r1240Den 1536 1172 607 := @join r1240Packed 1240 r1240Den 1536 768 404 582 25 r1240Part2 r1240Part3
private theorem r1240S0N2708 : Budget r1240Packed 1240 r1240Den 0 2708 918 := @join r1240Packed 1240 r1240Den 0 1536 1172 311 607 r1240S0N1536 r1240S1536N1172
theorem r1240 : (∑ j : Row, |coeff 1240 j|) ≤ 8/10^11 :=
  close_row 1240 (p:=r1240Packed) (d:=r1240Den) (b:=918) r1240Bits r1240Scale (by decide) r1240S0N2708
#print axioms r1240
end HopfSpec.MixedReport.FrozenRows.RowBatch
