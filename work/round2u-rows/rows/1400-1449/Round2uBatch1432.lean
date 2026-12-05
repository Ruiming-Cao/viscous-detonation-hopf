import Round2uBatch1432P0
import Round2uBatch1432P1
import Round2uBatch1432P2
import Round2uBatch1432P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1432S0N1536 : Budget r1432Packed 1432 r1432Den 0 1536 183 := @join r1432Packed 1432 r1432Den 0 768 768 48 135 r1432Part0 r1432Part1
private theorem r1432S1536N1172 : Budget r1432Packed 1432 r1432Den 1536 1172 610 := @join r1432Packed 1432 r1432Den 1536 768 404 585 25 r1432Part2 r1432Part3
private theorem r1432S0N2708 : Budget r1432Packed 1432 r1432Den 0 2708 793 := @join r1432Packed 1432 r1432Den 0 1536 1172 183 610 r1432S0N1536 r1432S1536N1172
theorem r1432 : (∑ j : Row, |coeff 1432 j|) ≤ 8/10^11 :=
  close_row 1432 (p:=r1432Packed) (d:=r1432Den) (b:=793) r1432Bits r1432Scale (by decide) r1432S0N2708
#print axioms r1432
end HopfSpec.MixedReport.FrozenRows.RowBatch
