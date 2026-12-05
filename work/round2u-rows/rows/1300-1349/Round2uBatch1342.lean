import Round2uBatch1342P0
import Round2uBatch1342P1
import Round2uBatch1342P2
import Round2uBatch1342P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1342S0N1536 : Budget r1342Packed 1342 r1342Den 0 1536 712 := @join r1342Packed 1342 r1342Den 0 768 768 48 664 r1342Part0 r1342Part1
private theorem r1342S1536N1172 : Budget r1342Packed 1342 r1342Den 1536 1172 2498 := @join r1342Packed 1342 r1342Den 1536 768 404 2473 25 r1342Part2 r1342Part3
private theorem r1342S0N2708 : Budget r1342Packed 1342 r1342Den 0 2708 3210 := @join r1342Packed 1342 r1342Den 0 1536 1172 712 2498 r1342S0N1536 r1342S1536N1172
theorem r1342 : (∑ j : Row, |coeff 1342 j|) ≤ 8/10^11 :=
  close_row 1342 (p:=r1342Packed) (d:=r1342Den) (b:=3210) r1342Bits r1342Scale (by decide) r1342S0N2708
#print axioms r1342
end HopfSpec.MixedReport.FrozenRows.RowBatch
