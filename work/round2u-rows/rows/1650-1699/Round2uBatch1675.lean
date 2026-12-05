import Round2uBatch1675P0
import Round2uBatch1675P1
import Round2uBatch1675P2
import Round2uBatch1675P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1675S0N1536 : Budget r1675Packed 1675 r1675Den 0 1536 96 := @join r1675Packed 1675 r1675Den 0 768 768 48 48 r1675Part0 r1675Part1
private theorem r1675S1536N1172 : Budget r1675Packed 1675 r1675Den 1536 1172 675 := @join r1675Packed 1675 r1675Den 1536 768 404 650 25 r1675Part2 r1675Part3
private theorem r1675S0N2708 : Budget r1675Packed 1675 r1675Den 0 2708 771 := @join r1675Packed 1675 r1675Den 0 1536 1172 96 675 r1675S0N1536 r1675S1536N1172
theorem r1675 : (∑ j : Row, |coeff 1675 j|) ≤ 8/10^11 :=
  close_row 1675 (p:=r1675Packed) (d:=r1675Den) (b:=771) r1675Bits r1675Scale (by decide) r1675S0N2708
#print axioms r1675
end HopfSpec.MixedReport.FrozenRows.RowBatch
