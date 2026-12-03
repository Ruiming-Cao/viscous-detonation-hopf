import Round2uBatch0524P0
import Round2uBatch0524P1
import Round2uBatch0524P2
import Round2uBatch0524P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0524S0N1536 : Budget r0524Packed 524 r0524Den 0 1536 797 := @join r0524Packed 524 r0524Den 0 768 768 210 587 r0524Part0 r0524Part1
private theorem r0524S1536N1172 : Budget r0524Packed 524 r0524Den 1536 1172 559 := @join r0524Packed 524 r0524Den 1536 768 404 534 25 r0524Part2 r0524Part3
private theorem r0524S0N2708 : Budget r0524Packed 524 r0524Den 0 2708 1356 := @join r0524Packed 524 r0524Den 0 1536 1172 797 559 r0524S0N1536 r0524S1536N1172
theorem r0524 : (∑ j : Row, |coeff 524 j|) ≤ 8/10^11 :=
  close_row 524 (p:=r0524Packed) (d:=r0524Den) (b:=1356) r0524Bits r0524Scale (by decide) r0524S0N2708
#print axioms r0524
end HopfSpec.MixedReport.FrozenRows.RowBatch
