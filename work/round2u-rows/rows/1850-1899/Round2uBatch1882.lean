import Round2uBatch1882P0
import Round2uBatch1882P1
import Round2uBatch1882P2
import Round2uBatch1882P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1882S0N1536 : Budget r1882Packed 1882 r1882Den 0 1536 96 := @join r1882Packed 1882 r1882Den 0 768 768 48 48 r1882Part0 r1882Part1
private theorem r1882S1536N1172 : Budget r1882Packed 1882 r1882Den 1536 1172 1204 := @join r1882Packed 1882 r1882Den 1536 768 404 1179 25 r1882Part2 r1882Part3
private theorem r1882S0N2708 : Budget r1882Packed 1882 r1882Den 0 2708 1300 := @join r1882Packed 1882 r1882Den 0 1536 1172 96 1204 r1882S0N1536 r1882S1536N1172
theorem r1882 : (∑ j : Row, |coeff 1882 j|) ≤ 8/10^11 :=
  close_row 1882 (p:=r1882Packed) (d:=r1882Den) (b:=1300) r1882Bits r1882Scale (by decide) r1882S0N2708
#print axioms r1882
end HopfSpec.MixedReport.FrozenRows.RowBatch
