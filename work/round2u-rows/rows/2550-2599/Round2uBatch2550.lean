import Round2uBatch2550P0
import Round2uBatch2550P1
import Round2uBatch2550P2
import Round2uBatch2550P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2550S0N1536 : Budget r2550Packed 2550 r2550Den 0 1536 96 := @join r2550Packed 2550 r2550Den 0 768 768 48 48 r2550Part0 r2550Part1
private theorem r2550S1536N1172 : Budget r2550Packed 2550 r2550Den 1536 1172 5585 := @join r2550Packed 2550 r2550Den 1536 768 404 48 5537 r2550Part2 r2550Part3
private theorem r2550S0N2708 : Budget r2550Packed 2550 r2550Den 0 2708 5681 := @join r2550Packed 2550 r2550Den 0 1536 1172 96 5585 r2550S0N1536 r2550S1536N1172
theorem r2550 : (∑ j : Row, |coeff 2550 j|) ≤ 8/10^11 :=
  close_row 2550 (p:=r2550Packed) (d:=r2550Den) (b:=5681) r2550Bits r2550Scale (by decide) r2550S0N2708
#print axioms r2550
end HopfSpec.MixedReport.FrozenRows.RowBatch
