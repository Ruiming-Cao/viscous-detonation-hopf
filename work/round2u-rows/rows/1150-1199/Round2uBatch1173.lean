import Round2uBatch1173P0
import Round2uBatch1173P1
import Round2uBatch1173P2
import Round2uBatch1173P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1173S0N1536 : Budget r1173Packed 1173 r1173Den 0 1536 712 := @join r1173Packed 1173 r1173Den 0 768 768 48 664 r1173Part0 r1173Part1
private theorem r1173S1536N1172 : Budget r1173Packed 1173 r1173Den 1536 1172 1333 := @join r1173Packed 1173 r1173Den 1536 768 404 1308 25 r1173Part2 r1173Part3
private theorem r1173S0N2708 : Budget r1173Packed 1173 r1173Den 0 2708 2045 := @join r1173Packed 1173 r1173Den 0 1536 1172 712 1333 r1173S0N1536 r1173S1536N1172
theorem r1173 : (∑ j : Row, |coeff 1173 j|) ≤ 8/10^11 :=
  close_row 1173 (p:=r1173Packed) (d:=r1173Den) (b:=2045) r1173Bits r1173Scale (by decide) r1173S0N2708
#print axioms r1173
end HopfSpec.MixedReport.FrozenRows.RowBatch
