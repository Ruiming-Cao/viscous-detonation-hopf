import Round2uBatch1936P0
import Round2uBatch1936P1
import Round2uBatch1936P2
import Round2uBatch1936P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1936S0N1536 : Budget r1936Packed 1936 r1936Den 0 1536 96 := @join r1936Packed 1936 r1936Den 0 768 768 48 48 r1936Part0 r1936Part1
private theorem r1936S1536N1172 : Budget r1936Packed 1936 r1936Den 1536 1172 275 := @join r1936Packed 1936 r1936Den 1536 768 404 250 25 r1936Part2 r1936Part3
private theorem r1936S0N2708 : Budget r1936Packed 1936 r1936Den 0 2708 371 := @join r1936Packed 1936 r1936Den 0 1536 1172 96 275 r1936S0N1536 r1936S1536N1172
theorem r1936 : (∑ j : Row, |coeff 1936 j|) ≤ 8/10^11 :=
  close_row 1936 (p:=r1936Packed) (d:=r1936Den) (b:=371) r1936Bits r1936Scale (by decide) r1936S0N2708
#print axioms r1936
end HopfSpec.MixedReport.FrozenRows.RowBatch
