import Round2uBatch1910P0
import Round2uBatch1910P1
import Round2uBatch1910P2
import Round2uBatch1910P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1910S0N1536 : Budget r1910Packed 1910 r1910Den 0 1536 96 := @join r1910Packed 1910 r1910Den 0 768 768 48 48 r1910Part0 r1910Part1
private theorem r1910S1536N1172 : Budget r1910Packed 1910 r1910Den 1536 1172 1138 := @join r1910Packed 1910 r1910Den 1536 768 404 1113 25 r1910Part2 r1910Part3
private theorem r1910S0N2708 : Budget r1910Packed 1910 r1910Den 0 2708 1234 := @join r1910Packed 1910 r1910Den 0 1536 1172 96 1138 r1910S0N1536 r1910S1536N1172
theorem r1910 : (∑ j : Row, |coeff 1910 j|) ≤ 8/10^11 :=
  close_row 1910 (p:=r1910Packed) (d:=r1910Den) (b:=1234) r1910Bits r1910Scale (by decide) r1910S0N2708
#print axioms r1910
end HopfSpec.MixedReport.FrozenRows.RowBatch
