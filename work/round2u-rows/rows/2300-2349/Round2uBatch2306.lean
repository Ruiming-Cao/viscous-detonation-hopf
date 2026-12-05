import Round2uBatch2306P0
import Round2uBatch2306P1
import Round2uBatch2306P2
import Round2uBatch2306P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2306S0N1536 : Budget r2306Packed 2306 r2306Den 0 1536 96 := @join r2306Packed 2306 r2306Den 0 768 768 48 48 r2306Part0 r2306Part1
private theorem r2306S1536N1172 : Budget r2306Packed 2306 r2306Den 1536 1172 356 := @join r2306Packed 2306 r2306Den 1536 768 404 71 285 r2306Part2 r2306Part3
private theorem r2306S0N2708 : Budget r2306Packed 2306 r2306Den 0 2708 452 := @join r2306Packed 2306 r2306Den 0 1536 1172 96 356 r2306S0N1536 r2306S1536N1172
theorem r2306 : (∑ j : Row, |coeff 2306 j|) ≤ 8/10^11 :=
  close_row 2306 (p:=r2306Packed) (d:=r2306Den) (b:=452) r2306Bits r2306Scale (by decide) r2306S0N2708
#print axioms r2306
end HopfSpec.MixedReport.FrozenRows.RowBatch
