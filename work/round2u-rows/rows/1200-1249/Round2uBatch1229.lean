import Round2uBatch1229P0
import Round2uBatch1229P1
import Round2uBatch1229P2
import Round2uBatch1229P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1229S0N1536 : Budget r1229Packed 1229 r1229Den 0 1536 689 := @join r1229Packed 1229 r1229Den 0 768 768 48 641 r1229Part0 r1229Part1
private theorem r1229S1536N1172 : Budget r1229Packed 1229 r1229Den 1536 1172 1409 := @join r1229Packed 1229 r1229Den 1536 768 404 1384 25 r1229Part2 r1229Part3
private theorem r1229S0N2708 : Budget r1229Packed 1229 r1229Den 0 2708 2098 := @join r1229Packed 1229 r1229Den 0 1536 1172 689 1409 r1229S0N1536 r1229S1536N1172
theorem r1229 : (∑ j : Row, |coeff 1229 j|) ≤ 8/10^11 :=
  close_row 1229 (p:=r1229Packed) (d:=r1229Den) (b:=2098) r1229Bits r1229Scale (by decide) r1229S0N2708
#print axioms r1229
end HopfSpec.MixedReport.FrozenRows.RowBatch
