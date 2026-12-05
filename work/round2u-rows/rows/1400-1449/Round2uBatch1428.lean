import Round2uBatch1428P0
import Round2uBatch1428P1
import Round2uBatch1428P2
import Round2uBatch1428P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1428S0N1536 : Budget r1428Packed 1428 r1428Den 0 1536 185 := @join r1428Packed 1428 r1428Den 0 768 768 48 137 r1428Part0 r1428Part1
private theorem r1428S1536N1172 : Budget r1428Packed 1428 r1428Den 1536 1172 622 := @join r1428Packed 1428 r1428Den 1536 768 404 597 25 r1428Part2 r1428Part3
private theorem r1428S0N2708 : Budget r1428Packed 1428 r1428Den 0 2708 807 := @join r1428Packed 1428 r1428Den 0 1536 1172 185 622 r1428S0N1536 r1428S1536N1172
theorem r1428 : (∑ j : Row, |coeff 1428 j|) ≤ 8/10^11 :=
  close_row 1428 (p:=r1428Packed) (d:=r1428Den) (b:=807) r1428Bits r1428Scale (by decide) r1428S0N2708
#print axioms r1428
end HopfSpec.MixedReport.FrozenRows.RowBatch
