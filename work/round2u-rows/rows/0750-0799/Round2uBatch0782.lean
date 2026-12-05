import Round2uBatch0782P0
import Round2uBatch0782P1
import Round2uBatch0782P2
import Round2uBatch0782P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0782S0N1536 : Budget r0782Packed 782 r0782Den 0 1536 2303 := @join r0782Packed 782 r0782Den 0 768 768 54 2249 r0782Part0 r0782Part1
private theorem r0782S1536N1172 : Budget r0782Packed 782 r0782Den 1536 1172 2216 := @join r0782Packed 782 r0782Den 1536 768 404 2191 25 r0782Part2 r0782Part3
private theorem r0782S0N2708 : Budget r0782Packed 782 r0782Den 0 2708 4519 := @join r0782Packed 782 r0782Den 0 1536 1172 2303 2216 r0782S0N1536 r0782S1536N1172
theorem r0782 : (∑ j : Row, |coeff 782 j|) ≤ 8/10^11 :=
  close_row 782 (p:=r0782Packed) (d:=r0782Den) (b:=4519) r0782Bits r0782Scale (by decide) r0782S0N2708
#print axioms r0782
end HopfSpec.MixedReport.FrozenRows.RowBatch
