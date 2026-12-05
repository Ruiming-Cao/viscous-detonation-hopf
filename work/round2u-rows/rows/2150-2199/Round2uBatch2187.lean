import Round2uBatch2187P0
import Round2uBatch2187P1
import Round2uBatch2187P2
import Round2uBatch2187P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2187S0N1536 : Budget r2187Packed 2187 r2187Den 0 1536 96 := @join r2187Packed 2187 r2187Den 0 768 768 48 48 r2187Part0 r2187Part1
private theorem r2187S1536N1172 : Budget r2187Packed 2187 r2187Den 1536 1172 150 := @join r2187Packed 2187 r2187Den 1536 768 404 125 25 r2187Part2 r2187Part3
private theorem r2187S0N2708 : Budget r2187Packed 2187 r2187Den 0 2708 246 := @join r2187Packed 2187 r2187Den 0 1536 1172 96 150 r2187S0N1536 r2187S1536N1172
theorem r2187 : (∑ j : Row, |coeff 2187 j|) ≤ 8/10^11 :=
  close_row 2187 (p:=r2187Packed) (d:=r2187Den) (b:=246) r2187Bits r2187Scale (by decide) r2187S0N2708
#print axioms r2187
end HopfSpec.MixedReport.FrozenRows.RowBatch
