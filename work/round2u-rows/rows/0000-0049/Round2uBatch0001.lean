import Round2uBatch0001P0
import Round2uBatch0001P1
import Round2uBatch0001P2
import Round2uBatch0001P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0001S0N1536 : Budget r0001Packed 1 r0001Den 0 1536 5536 := @join r0001Packed 1 r0001Den 0 768 768 2781 2755 r0001Part0 r0001Part1
private theorem r0001S1536N1172 : Budget r0001Packed 1 r0001Den 1536 1172 2972 := @join r0001Packed 1 r0001Den 1536 768 404 2945 27 r0001Part2 r0001Part3
private theorem r0001S0N2708 : Budget r0001Packed 1 r0001Den 0 2708 8508 := @join r0001Packed 1 r0001Den 0 1536 1172 5536 2972 r0001S0N1536 r0001S1536N1172
theorem r0001 : (∑ j : Row, |coeff 1 j|) ≤ 8/10^11 :=
  close_row 1 (p:=r0001Packed) (d:=r0001Den) (b:=8508) r0001Bits r0001Scale (by decide) r0001S0N2708
#print axioms r0001
end HopfSpec.MixedReport.FrozenRows.RowBatch
