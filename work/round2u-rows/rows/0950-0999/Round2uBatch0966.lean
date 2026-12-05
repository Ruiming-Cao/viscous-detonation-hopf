import Round2uBatch0966P0
import Round2uBatch0966P1
import Round2uBatch0966P2
import Round2uBatch0966P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0966S0N1536 : Budget r0966Packed 966 r0966Den 0 1536 1878 := @join r0966Packed 966 r0966Den 0 768 768 48 1830 r0966Part0 r0966Part1
private theorem r0966S1536N1172 : Budget r0966Packed 966 r0966Den 1536 1172 2449 := @join r0966Packed 966 r0966Den 1536 768 404 2423 26 r0966Part2 r0966Part3
private theorem r0966S0N2708 : Budget r0966Packed 966 r0966Den 0 2708 4327 := @join r0966Packed 966 r0966Den 0 1536 1172 1878 2449 r0966S0N1536 r0966S1536N1172
theorem r0966 : (∑ j : Row, |coeff 966 j|) ≤ 8/10^11 :=
  close_row 966 (p:=r0966Packed) (d:=r0966Den) (b:=4327) r0966Bits r0966Scale (by decide) r0966S0N2708
#print axioms r0966
end HopfSpec.MixedReport.FrozenRows.RowBatch
