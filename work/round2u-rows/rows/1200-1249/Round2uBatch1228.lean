import Round2uBatch1228P0
import Round2uBatch1228P1
import Round2uBatch1228P2
import Round2uBatch1228P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1228S0N1536 : Budget r1228Packed 1228 r1228Den 0 1536 338 := @join r1228Packed 1228 r1228Den 0 768 768 48 290 r1228Part0 r1228Part1
private theorem r1228S1536N1172 : Budget r1228Packed 1228 r1228Den 1536 1172 583 := @join r1228Packed 1228 r1228Den 1536 768 404 558 25 r1228Part2 r1228Part3
private theorem r1228S0N2708 : Budget r1228Packed 1228 r1228Den 0 2708 921 := @join r1228Packed 1228 r1228Den 0 1536 1172 338 583 r1228S0N1536 r1228S1536N1172
theorem r1228 : (∑ j : Row, |coeff 1228 j|) ≤ 8/10^11 :=
  close_row 1228 (p:=r1228Packed) (d:=r1228Den) (b:=921) r1228Bits r1228Scale (by decide) r1228S0N2708
#print axioms r1228
end HopfSpec.MixedReport.FrozenRows.RowBatch
