import Round2uBatch0157P0
import Round2uBatch0157P1
import Round2uBatch0157P2
import Round2uBatch0157P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0157S0N1536 : Budget r0157Packed 157 r0157Den 0 1536 2294 := @join r0157Packed 157 r0157Den 0 768 768 1039 1255 r0157Part0 r0157Part1
private theorem r0157S1536N1172 : Budget r0157Packed 157 r0157Den 1536 1172 1393 := @join r0157Packed 157 r0157Den 1536 768 404 1368 25 r0157Part2 r0157Part3
private theorem r0157S0N2708 : Budget r0157Packed 157 r0157Den 0 2708 3687 := @join r0157Packed 157 r0157Den 0 1536 1172 2294 1393 r0157S0N1536 r0157S1536N1172
theorem r0157 : (∑ j : Row, |coeff 157 j|) ≤ 8/10^11 :=
  close_row 157 (p:=r0157Packed) (d:=r0157Den) (b:=3687) r0157Bits r0157Scale (by decide) r0157S0N2708
#print axioms r0157
end HopfSpec.MixedReport.FrozenRows.RowBatch
