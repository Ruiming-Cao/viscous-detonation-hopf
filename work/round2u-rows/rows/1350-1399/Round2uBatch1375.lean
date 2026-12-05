import Round2uBatch1375P0
import Round2uBatch1375P1
import Round2uBatch1375P2
import Round2uBatch1375P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1375S0N1536 : Budget r1375Packed 1375 r1375Den 0 1536 306 := @join r1375Packed 1375 r1375Den 0 768 768 48 258 r1375Part0 r1375Part1
private theorem r1375S1536N1172 : Budget r1375Packed 1375 r1375Den 1536 1172 778 := @join r1375Packed 1375 r1375Den 1536 768 404 753 25 r1375Part2 r1375Part3
private theorem r1375S0N2708 : Budget r1375Packed 1375 r1375Den 0 2708 1084 := @join r1375Packed 1375 r1375Den 0 1536 1172 306 778 r1375S0N1536 r1375S1536N1172
theorem r1375 : (∑ j : Row, |coeff 1375 j|) ≤ 8/10^11 :=
  close_row 1375 (p:=r1375Packed) (d:=r1375Den) (b:=1084) r1375Bits r1375Scale (by decide) r1375S0N2708
#print axioms r1375
end HopfSpec.MixedReport.FrozenRows.RowBatch
