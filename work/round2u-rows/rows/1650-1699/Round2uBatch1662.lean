import Round2uBatch1662P0
import Round2uBatch1662P1
import Round2uBatch1662P2
import Round2uBatch1662P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1662S0N1536 : Budget r1662Packed 1662 r1662Den 0 1536 96 := @join r1662Packed 1662 r1662Den 0 768 768 48 48 r1662Part0 r1662Part1
private theorem r1662S1536N1172 : Budget r1662Packed 1662 r1662Den 1536 1172 1987 := @join r1662Packed 1662 r1662Den 1536 768 404 1961 26 r1662Part2 r1662Part3
private theorem r1662S0N2708 : Budget r1662Packed 1662 r1662Den 0 2708 2083 := @join r1662Packed 1662 r1662Den 0 1536 1172 96 1987 r1662S0N1536 r1662S1536N1172
theorem r1662 : (∑ j : Row, |coeff 1662 j|) ≤ 8/10^11 :=
  close_row 1662 (p:=r1662Packed) (d:=r1662Den) (b:=2083) r1662Bits r1662Scale (by decide) r1662S0N2708
#print axioms r1662
end HopfSpec.MixedReport.FrozenRows.RowBatch
