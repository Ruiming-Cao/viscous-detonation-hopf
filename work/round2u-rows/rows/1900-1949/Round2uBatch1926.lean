import Round2uBatch1926P0
import Round2uBatch1926P1
import Round2uBatch1926P2
import Round2uBatch1926P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1926S0N1536 : Budget r1926Packed 1926 r1926Den 0 1536 96 := @join r1926Packed 1926 r1926Den 0 768 768 48 48 r1926Part0 r1926Part1
private theorem r1926S1536N1172 : Budget r1926Packed 1926 r1926Den 1536 1172 1071 := @join r1926Packed 1926 r1926Den 1536 768 404 1046 25 r1926Part2 r1926Part3
private theorem r1926S0N2708 : Budget r1926Packed 1926 r1926Den 0 2708 1167 := @join r1926Packed 1926 r1926Den 0 1536 1172 96 1071 r1926S0N1536 r1926S1536N1172
theorem r1926 : (∑ j : Row, |coeff 1926 j|) ≤ 8/10^11 :=
  close_row 1926 (p:=r1926Packed) (d:=r1926Den) (b:=1167) r1926Bits r1926Scale (by decide) r1926S0N2708
#print axioms r1926
end HopfSpec.MixedReport.FrozenRows.RowBatch
