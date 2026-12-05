import Round2uBatch0873P0
import Round2uBatch0873P1
import Round2uBatch0873P2
import Round2uBatch0873P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0873S0N1536 : Budget r0873Packed 873 r0873Den 0 1536 1270 := @join r0873Packed 873 r0873Den 0 768 768 48 1222 r0873Part0 r0873Part1
private theorem r0873S1536N1172 : Budget r0873Packed 873 r0873Den 1536 1172 1347 := @join r0873Packed 873 r0873Den 1536 768 404 1322 25 r0873Part2 r0873Part3
private theorem r0873S0N2708 : Budget r0873Packed 873 r0873Den 0 2708 2617 := @join r0873Packed 873 r0873Den 0 1536 1172 1270 1347 r0873S0N1536 r0873S1536N1172
theorem r0873 : (∑ j : Row, |coeff 873 j|) ≤ 8/10^11 :=
  close_row 873 (p:=r0873Packed) (d:=r0873Den) (b:=2617) r0873Bits r0873Scale (by decide) r0873S0N2708
#print axioms r0873
end HopfSpec.MixedReport.FrozenRows.RowBatch
