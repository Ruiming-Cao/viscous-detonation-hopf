import Round2uBatch1216P0
import Round2uBatch1216P1
import Round2uBatch1216P2
import Round2uBatch1216P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1216S0N1536 : Budget r1216Packed 1216 r1216Den 0 1536 339 := @join r1216Packed 1216 r1216Den 0 768 768 48 291 r1216Part0 r1216Part1
private theorem r1216S1536N1172 : Budget r1216Packed 1216 r1216Den 1536 1172 610 := @join r1216Packed 1216 r1216Den 1536 768 404 585 25 r1216Part2 r1216Part3
private theorem r1216S0N2708 : Budget r1216Packed 1216 r1216Den 0 2708 949 := @join r1216Packed 1216 r1216Den 0 1536 1172 339 610 r1216S0N1536 r1216S1536N1172
theorem r1216 : (∑ j : Row, |coeff 1216 j|) ≤ 8/10^11 :=
  close_row 1216 (p:=r1216Packed) (d:=r1216Den) (b:=949) r1216Bits r1216Scale (by decide) r1216S0N2708
#print axioms r1216
end HopfSpec.MixedReport.FrozenRows.RowBatch
