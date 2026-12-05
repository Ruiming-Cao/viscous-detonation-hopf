import Round2uBatch1195P0
import Round2uBatch1195P1
import Round2uBatch1195P2
import Round2uBatch1195P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1195S0N1536 : Budget r1195Packed 1195 r1195Den 0 1536 474 := @join r1195Packed 1195 r1195Den 0 768 768 48 426 r1195Part0 r1195Part1
private theorem r1195S1536N1172 : Budget r1195Packed 1195 r1195Den 1536 1172 799 := @join r1195Packed 1195 r1195Den 1536 768 404 774 25 r1195Part2 r1195Part3
private theorem r1195S0N2708 : Budget r1195Packed 1195 r1195Den 0 2708 1273 := @join r1195Packed 1195 r1195Den 0 1536 1172 474 799 r1195S0N1536 r1195S1536N1172
theorem r1195 : (∑ j : Row, |coeff 1195 j|) ≤ 8/10^11 :=
  close_row 1195 (p:=r1195Packed) (d:=r1195Den) (b:=1273) r1195Bits r1195Scale (by decide) r1195S0N2708
#print axioms r1195
end HopfSpec.MixedReport.FrozenRows.RowBatch
