import Round2uBatch1820P0
import Round2uBatch1820P1
import Round2uBatch1820P2
import Round2uBatch1820P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1820S0N1536 : Budget r1820Packed 1820 r1820Den 0 1536 96 := @join r1820Packed 1820 r1820Den 0 768 768 48 48 r1820Part0 r1820Part1
private theorem r1820S1536N1172 : Budget r1820Packed 1820 r1820Den 1536 1172 398 := @join r1820Packed 1820 r1820Den 1536 768 404 373 25 r1820Part2 r1820Part3
private theorem r1820S0N2708 : Budget r1820Packed 1820 r1820Den 0 2708 494 := @join r1820Packed 1820 r1820Den 0 1536 1172 96 398 r1820S0N1536 r1820S1536N1172
theorem r1820 : (∑ j : Row, |coeff 1820 j|) ≤ 8/10^11 :=
  close_row 1820 (p:=r1820Packed) (d:=r1820Den) (b:=494) r1820Bits r1820Scale (by decide) r1820S0N2708
#print axioms r1820
end HopfSpec.MixedReport.FrozenRows.RowBatch
