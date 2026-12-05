import Round2uBatch0770P0
import Round2uBatch0770P1
import Round2uBatch0770P2
import Round2uBatch0770P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0770S0N1536 : Budget r0770Packed 770 r0770Den 0 1536 2349 := @join r0770Packed 770 r0770Den 0 768 768 86 2263 r0770Part0 r0770Part1
private theorem r0770S1536N1172 : Budget r0770Packed 770 r0770Den 1536 1172 2363 := @join r0770Packed 770 r0770Den 1536 768 404 2338 25 r0770Part2 r0770Part3
private theorem r0770S0N2708 : Budget r0770Packed 770 r0770Den 0 2708 4712 := @join r0770Packed 770 r0770Den 0 1536 1172 2349 2363 r0770S0N1536 r0770S1536N1172
theorem r0770 : (∑ j : Row, |coeff 770 j|) ≤ 8/10^11 :=
  close_row 770 (p:=r0770Packed) (d:=r0770Den) (b:=4712) r0770Bits r0770Scale (by decide) r0770S0N2708
#print axioms r0770
end HopfSpec.MixedReport.FrozenRows.RowBatch
