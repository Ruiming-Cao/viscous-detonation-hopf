import Round2uBatch1453P0
import Round2uBatch1453P1
import Round2uBatch1453P2
import Round2uBatch1453P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1453S0N1536 : Budget r1453Packed 1453 r1453Den 0 1536 269 := @join r1453Packed 1453 r1453Den 0 768 768 48 221 r1453Part0 r1453Part1
private theorem r1453S1536N1172 : Budget r1453Packed 1453 r1453Den 1536 1172 1382 := @join r1453Packed 1453 r1453Den 1536 768 404 1357 25 r1453Part2 r1453Part3
private theorem r1453S0N2708 : Budget r1453Packed 1453 r1453Den 0 2708 1651 := @join r1453Packed 1453 r1453Den 0 1536 1172 269 1382 r1453S0N1536 r1453S1536N1172
theorem r1453 : (∑ j : Row, |coeff 1453 j|) ≤ 8/10^11 :=
  close_row 1453 (p:=r1453Packed) (d:=r1453Den) (b:=1651) r1453Bits r1453Scale (by decide) r1453S0N2708
#print axioms r1453
end HopfSpec.MixedReport.FrozenRows.RowBatch
