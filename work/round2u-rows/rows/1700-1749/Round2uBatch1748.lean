import Round2uBatch1748P0
import Round2uBatch1748P1
import Round2uBatch1748P2
import Round2uBatch1748P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1748S0N1536 : Budget r1748Packed 1748 r1748Den 0 1536 96 := @join r1748Packed 1748 r1748Den 0 768 768 48 48 r1748Part0 r1748Part1
private theorem r1748S1536N1172 : Budget r1748Packed 1748 r1748Den 1536 1172 432 := @join r1748Packed 1748 r1748Den 1536 768 404 407 25 r1748Part2 r1748Part3
private theorem r1748S0N2708 : Budget r1748Packed 1748 r1748Den 0 2708 528 := @join r1748Packed 1748 r1748Den 0 1536 1172 96 432 r1748S0N1536 r1748S1536N1172
theorem r1748 : (∑ j : Row, |coeff 1748 j|) ≤ 8/10^11 :=
  close_row 1748 (p:=r1748Packed) (d:=r1748Den) (b:=528) r1748Bits r1748Scale (by decide) r1748S0N2708
#print axioms r1748
end HopfSpec.MixedReport.FrozenRows.RowBatch
