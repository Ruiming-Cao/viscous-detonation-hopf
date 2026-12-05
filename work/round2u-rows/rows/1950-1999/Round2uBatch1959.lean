import Round2uBatch1959P0
import Round2uBatch1959P1
import Round2uBatch1959P2
import Round2uBatch1959P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1959S0N1536 : Budget r1959Packed 1959 r1959Den 0 1536 96 := @join r1959Packed 1959 r1959Den 0 768 768 48 48 r1959Part0 r1959Part1
private theorem r1959S1536N1172 : Budget r1959Packed 1959 r1959Den 1536 1172 361 := @join r1959Packed 1959 r1959Den 1536 768 404 336 25 r1959Part2 r1959Part3
private theorem r1959S0N2708 : Budget r1959Packed 1959 r1959Den 0 2708 457 := @join r1959Packed 1959 r1959Den 0 1536 1172 96 361 r1959S0N1536 r1959S1536N1172
theorem r1959 : (∑ j : Row, |coeff 1959 j|) ≤ 8/10^11 :=
  close_row 1959 (p:=r1959Packed) (d:=r1959Den) (b:=457) r1959Bits r1959Scale (by decide) r1959S0N2708
#print axioms r1959
end HopfSpec.MixedReport.FrozenRows.RowBatch
