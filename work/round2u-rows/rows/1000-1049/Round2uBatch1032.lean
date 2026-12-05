import Round2uBatch1032P0
import Round2uBatch1032P1
import Round2uBatch1032P2
import Round2uBatch1032P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1032S0N1536 : Budget r1032Packed 1032 r1032Den 0 1536 449 := @join r1032Packed 1032 r1032Den 0 768 768 48 401 r1032Part0 r1032Part1
private theorem r1032S1536N1172 : Budget r1032Packed 1032 r1032Den 1536 1172 604 := @join r1032Packed 1032 r1032Den 1536 768 404 579 25 r1032Part2 r1032Part3
private theorem r1032S0N2708 : Budget r1032Packed 1032 r1032Den 0 2708 1053 := @join r1032Packed 1032 r1032Den 0 1536 1172 449 604 r1032S0N1536 r1032S1536N1172
theorem r1032 : (∑ j : Row, |coeff 1032 j|) ≤ 8/10^11 :=
  close_row 1032 (p:=r1032Packed) (d:=r1032Den) (b:=1053) r1032Bits r1032Scale (by decide) r1032S0N2708
#print axioms r1032
end HopfSpec.MixedReport.FrozenRows.RowBatch
