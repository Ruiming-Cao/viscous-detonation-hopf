import Round2uBatch1036P0
import Round2uBatch1036P1
import Round2uBatch1036P2
import Round2uBatch1036P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1036S0N1536 : Budget r1036Packed 1036 r1036Den 0 1536 450 := @join r1036Packed 1036 r1036Den 0 768 768 48 402 r1036Part0 r1036Part1
private theorem r1036S1536N1172 : Budget r1036Packed 1036 r1036Den 1536 1172 626 := @join r1036Packed 1036 r1036Den 1536 768 404 601 25 r1036Part2 r1036Part3
private theorem r1036S0N2708 : Budget r1036Packed 1036 r1036Den 0 2708 1076 := @join r1036Packed 1036 r1036Den 0 1536 1172 450 626 r1036S0N1536 r1036S1536N1172
theorem r1036 : (∑ j : Row, |coeff 1036 j|) ≤ 8/10^11 :=
  close_row 1036 (p:=r1036Packed) (d:=r1036Den) (b:=1076) r1036Bits r1036Scale (by decide) r1036S0N2708
#print axioms r1036
end HopfSpec.MixedReport.FrozenRows.RowBatch
