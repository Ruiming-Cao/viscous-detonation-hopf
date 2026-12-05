import Round2uBatch1374P0
import Round2uBatch1374P1
import Round2uBatch1374P2
import Round2uBatch1374P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1374S0N1536 : Budget r1374Packed 1374 r1374Den 0 1536 613 := @join r1374Packed 1374 r1374Den 0 768 768 48 565 r1374Part0 r1374Part1
private theorem r1374S1536N1172 : Budget r1374Packed 1374 r1374Den 1536 1172 2274 := @join r1374Packed 1374 r1374Den 1536 768 404 2249 25 r1374Part2 r1374Part3
private theorem r1374S0N2708 : Budget r1374Packed 1374 r1374Den 0 2708 2887 := @join r1374Packed 1374 r1374Den 0 1536 1172 613 2274 r1374S0N1536 r1374S1536N1172
theorem r1374 : (∑ j : Row, |coeff 1374 j|) ≤ 8/10^11 :=
  close_row 1374 (p:=r1374Packed) (d:=r1374Den) (b:=2887) r1374Bits r1374Scale (by decide) r1374S0N2708
#print axioms r1374
end HopfSpec.MixedReport.FrozenRows.RowBatch
