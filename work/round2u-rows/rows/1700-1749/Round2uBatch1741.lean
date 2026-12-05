import Round2uBatch1741P0
import Round2uBatch1741P1
import Round2uBatch1741P2
import Round2uBatch1741P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1741S0N1536 : Budget r1741Packed 1741 r1741Den 0 1536 96 := @join r1741Packed 1741 r1741Den 0 768 768 48 48 r1741Part0 r1741Part1
private theorem r1741S1536N1172 : Budget r1741Packed 1741 r1741Den 1536 1172 986 := @join r1741Packed 1741 r1741Den 1536 768 404 961 25 r1741Part2 r1741Part3
private theorem r1741S0N2708 : Budget r1741Packed 1741 r1741Den 0 2708 1082 := @join r1741Packed 1741 r1741Den 0 1536 1172 96 986 r1741S0N1536 r1741S1536N1172
theorem r1741 : (∑ j : Row, |coeff 1741 j|) ≤ 8/10^11 :=
  close_row 1741 (p:=r1741Packed) (d:=r1741Den) (b:=1082) r1741Bits r1741Scale (by decide) r1741S0N2708
#print axioms r1741
end HopfSpec.MixedReport.FrozenRows.RowBatch
