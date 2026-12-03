import Round2uBatch0428P0
import Round2uBatch0428P1
import Round2uBatch0428P2
import Round2uBatch0428P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0428S0N1536 : Budget r0428Packed 428 r0428Den 0 1536 837 := @join r0428Packed 428 r0428Den 0 768 768 275 562 r0428Part0 r0428Part1
private theorem r0428S1536N1172 : Budget r0428Packed 428 r0428Den 1536 1172 600 := @join r0428Packed 428 r0428Den 1536 768 404 575 25 r0428Part2 r0428Part3
private theorem r0428S0N2708 : Budget r0428Packed 428 r0428Den 0 2708 1437 := @join r0428Packed 428 r0428Den 0 1536 1172 837 600 r0428S0N1536 r0428S1536N1172
theorem r0428 : (∑ j : Row, |coeff 428 j|) ≤ 8/10^11 :=
  close_row 428 (p:=r0428Packed) (d:=r0428Den) (b:=1437) r0428Bits r0428Scale (by decide) r0428S0N2708
#print axioms r0428
end HopfSpec.MixedReport.FrozenRows.RowBatch
