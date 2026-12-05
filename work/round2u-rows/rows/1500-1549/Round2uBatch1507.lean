import Round2uBatch1507P0
import Round2uBatch1507P1
import Round2uBatch1507P2
import Round2uBatch1507P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1507S0N1536 : Budget r1507Packed 1507 r1507Den 0 1536 156 := @join r1507Packed 1507 r1507Den 0 768 768 48 108 r1507Part0 r1507Part1
private theorem r1507S1536N1172 : Budget r1507Packed 1507 r1507Den 1536 1172 793 := @join r1507Packed 1507 r1507Den 1536 768 404 768 25 r1507Part2 r1507Part3
private theorem r1507S0N2708 : Budget r1507Packed 1507 r1507Den 0 2708 949 := @join r1507Packed 1507 r1507Den 0 1536 1172 156 793 r1507S0N1536 r1507S1536N1172
theorem r1507 : (∑ j : Row, |coeff 1507 j|) ≤ 8/10^11 :=
  close_row 1507 (p:=r1507Packed) (d:=r1507Den) (b:=949) r1507Bits r1507Scale (by decide) r1507S0N2708
#print axioms r1507
end HopfSpec.MixedReport.FrozenRows.RowBatch
