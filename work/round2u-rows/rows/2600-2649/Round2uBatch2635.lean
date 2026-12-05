import Round2uBatch2635P0
import Round2uBatch2635P1
import Round2uBatch2635P2
import Round2uBatch2635P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2635S0N1536 : Budget r2635Packed 2635 r2635Den 0 1536 96 := @join r2635Packed 2635 r2635Den 0 768 768 48 48 r2635Part0 r2635Part1
private theorem r2635S1536N1172 : Budget r2635Packed 2635 r2635Den 1536 1172 863 := @join r2635Packed 2635 r2635Den 1536 768 404 48 815 r2635Part2 r2635Part3
private theorem r2635S0N2708 : Budget r2635Packed 2635 r2635Den 0 2708 959 := @join r2635Packed 2635 r2635Den 0 1536 1172 96 863 r2635S0N1536 r2635S1536N1172
theorem r2635 : (∑ j : Row, |coeff 2635 j|) ≤ 8/10^11 :=
  close_row 2635 (p:=r2635Packed) (d:=r2635Den) (b:=959) r2635Bits r2635Scale (by decide) r2635S0N2708
#print axioms r2635
end HopfSpec.MixedReport.FrozenRows.RowBatch
