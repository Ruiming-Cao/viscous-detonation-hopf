import Round2uBatch0439P0
import Round2uBatch0439P1
import Round2uBatch0439P2
import Round2uBatch0439P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0439S0N1536 : Budget r0439Packed 439 r0439Den 0 1536 1168 := @join r0439Packed 439 r0439Den 0 768 768 391 777 r0439Part0 r0439Part1
private theorem r0439S1536N1172 : Budget r0439Packed 439 r0439Den 1536 1172 823 := @join r0439Packed 439 r0439Den 1536 768 404 798 25 r0439Part2 r0439Part3
private theorem r0439S0N2708 : Budget r0439Packed 439 r0439Den 0 2708 1991 := @join r0439Packed 439 r0439Den 0 1536 1172 1168 823 r0439S0N1536 r0439S1536N1172
theorem r0439 : (∑ j : Row, |coeff 439 j|) ≤ 8/10^11 :=
  close_row 439 (p:=r0439Packed) (d:=r0439Den) (b:=1991) r0439Bits r0439Scale (by decide) r0439S0N2708
#print axioms r0439
end HopfSpec.MixedReport.FrozenRows.RowBatch
