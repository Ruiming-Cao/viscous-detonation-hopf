import Round2uBatch1306P0
import Round2uBatch1306P1
import Round2uBatch1306P2
import Round2uBatch1306P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1306S0N1536 : Budget r1306Packed 1306 r1306Den 0 1536 939 := @join r1306Packed 1306 r1306Den 0 768 768 48 891 r1306Part0 r1306Part1
private theorem r1306S1536N1172 : Budget r1306Packed 1306 r1306Den 1536 1172 2345 := @join r1306Packed 1306 r1306Den 1536 768 404 2320 25 r1306Part2 r1306Part3
private theorem r1306S0N2708 : Budget r1306Packed 1306 r1306Den 0 2708 3284 := @join r1306Packed 1306 r1306Den 0 1536 1172 939 2345 r1306S0N1536 r1306S1536N1172
theorem r1306 : (∑ j : Row, |coeff 1306 j|) ≤ 8/10^11 :=
  close_row 1306 (p:=r1306Packed) (d:=r1306Den) (b:=3284) r1306Bits r1306Scale (by decide) r1306S0N2708
#print axioms r1306
end HopfSpec.MixedReport.FrozenRows.RowBatch
