import Round2uBatch1005P0
import Round2uBatch1005P1
import Round2uBatch1005P2
import Round2uBatch1005P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1005S0N1536 : Budget r1005Packed 1005 r1005Den 0 1536 1096 := @join r1005Packed 1005 r1005Den 0 768 768 48 1048 r1005Part0 r1005Part1
private theorem r1005S1536N1172 : Budget r1005Packed 1005 r1005Den 1536 1172 1364 := @join r1005Packed 1005 r1005Den 1536 768 404 1339 25 r1005Part2 r1005Part3
private theorem r1005S0N2708 : Budget r1005Packed 1005 r1005Den 0 2708 2460 := @join r1005Packed 1005 r1005Den 0 1536 1172 1096 1364 r1005S0N1536 r1005S1536N1172
theorem r1005 : (∑ j : Row, |coeff 1005 j|) ≤ 8/10^11 :=
  close_row 1005 (p:=r1005Packed) (d:=r1005Den) (b:=2460) r1005Bits r1005Scale (by decide) r1005S0N2708
#print axioms r1005
end HopfSpec.MixedReport.FrozenRows.RowBatch
