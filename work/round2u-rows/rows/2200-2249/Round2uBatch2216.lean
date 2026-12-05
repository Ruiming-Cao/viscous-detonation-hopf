import Round2uBatch2216P0
import Round2uBatch2216P1
import Round2uBatch2216P2
import Round2uBatch2216P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2216S0N1536 : Budget r2216Packed 2216 r2216Den 0 1536 96 := @join r2216Packed 2216 r2216Den 0 768 768 48 48 r2216Part0 r2216Part1
private theorem r2216S1536N1172 : Budget r2216Packed 2216 r2216Den 1536 1172 111 := @join r2216Packed 2216 r2216Den 1536 768 404 86 25 r2216Part2 r2216Part3
private theorem r2216S0N2708 : Budget r2216Packed 2216 r2216Den 0 2708 207 := @join r2216Packed 2216 r2216Den 0 1536 1172 96 111 r2216S0N1536 r2216S1536N1172
theorem r2216 : (∑ j : Row, |coeff 2216 j|) ≤ 8/10^11 :=
  close_row 2216 (p:=r2216Packed) (d:=r2216Den) (b:=207) r2216Bits r2216Scale (by decide) r2216S0N2708
#print axioms r2216
end HopfSpec.MixedReport.FrozenRows.RowBatch
