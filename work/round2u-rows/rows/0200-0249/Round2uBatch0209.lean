import Round2uBatch0209P0
import Round2uBatch0209P1
import Round2uBatch0209P2
import Round2uBatch0209P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0209S0N1536 : Budget r0209Packed 209 r0209Den 0 1536 2230 := @join r0209Packed 209 r0209Den 0 768 768 955 1275 r0209Part0 r0209Part1
private theorem r0209S1536N1172 : Budget r0209Packed 209 r0209Den 1536 1172 1349 := @join r0209Packed 209 r0209Den 1536 768 404 1324 25 r0209Part2 r0209Part3
private theorem r0209S0N2708 : Budget r0209Packed 209 r0209Den 0 2708 3579 := @join r0209Packed 209 r0209Den 0 1536 1172 2230 1349 r0209S0N1536 r0209S1536N1172
theorem r0209 : (∑ j : Row, |coeff 209 j|) ≤ 8/10^11 :=
  close_row 209 (p:=r0209Packed) (d:=r0209Den) (b:=3579) r0209Bits r0209Scale (by decide) r0209S0N2708
#print axioms r0209
end HopfSpec.MixedReport.FrozenRows.RowBatch
