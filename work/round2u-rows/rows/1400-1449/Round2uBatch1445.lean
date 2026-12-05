import Round2uBatch1445P0
import Round2uBatch1445P1
import Round2uBatch1445P2
import Round2uBatch1445P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1445S0N1536 : Budget r1445Packed 1445 r1445Den 0 1536 286 := @join r1445Packed 1445 r1445Den 0 768 768 48 238 r1445Part0 r1445Part1
private theorem r1445S1536N1172 : Budget r1445Packed 1445 r1445Den 1536 1172 1389 := @join r1445Packed 1445 r1445Den 1536 768 404 1364 25 r1445Part2 r1445Part3
private theorem r1445S0N2708 : Budget r1445Packed 1445 r1445Den 0 2708 1675 := @join r1445Packed 1445 r1445Den 0 1536 1172 286 1389 r1445S0N1536 r1445S1536N1172
theorem r1445 : (∑ j : Row, |coeff 1445 j|) ≤ 8/10^11 :=
  close_row 1445 (p:=r1445Packed) (d:=r1445Den) (b:=1675) r1445Bits r1445Scale (by decide) r1445S0N2708
#print axioms r1445
end HopfSpec.MixedReport.FrozenRows.RowBatch
