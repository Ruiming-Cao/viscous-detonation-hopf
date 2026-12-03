import Round2uBatch0005P0
import Round2uBatch0005P1
import Round2uBatch0005P2
import Round2uBatch0005P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0005S0N1536 : Budget r0005Packed 5 r0005Den 0 1536 2573 := @join r0005Packed 5 r0005Den 0 768 768 1238 1335 r0005Part0 r0005Part1
private theorem r0005S1536N1172 : Budget r0005Packed 5 r0005Den 1536 1172 1403 := @join r0005Packed 5 r0005Den 1536 768 404 1378 25 r0005Part2 r0005Part3
private theorem r0005S0N2708 : Budget r0005Packed 5 r0005Den 0 2708 3976 := @join r0005Packed 5 r0005Den 0 1536 1172 2573 1403 r0005S0N1536 r0005S1536N1172
theorem r0005 : (∑ j : Row, |coeff 5 j|) ≤ 8/10^11 :=
  close_row 5 (p:=r0005Packed) (d:=r0005Den) (b:=3976) r0005Bits r0005Scale (by decide) r0005S0N2708
#print axioms r0005
end HopfSpec.MixedReport.FrozenRows.RowBatch
