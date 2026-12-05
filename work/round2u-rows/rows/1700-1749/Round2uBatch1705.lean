import Round2uBatch1705P0
import Round2uBatch1705P1
import Round2uBatch1705P2
import Round2uBatch1705P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1705S0N1536 : Budget r1705Packed 1705 r1705Den 0 1536 96 := @join r1705Packed 1705 r1705Den 0 768 768 48 48 r1705Part0 r1705Part1
private theorem r1705S1536N1172 : Budget r1705Packed 1705 r1705Den 1536 1172 1077 := @join r1705Packed 1705 r1705Den 1536 768 404 1052 25 r1705Part2 r1705Part3
private theorem r1705S0N2708 : Budget r1705Packed 1705 r1705Den 0 2708 1173 := @join r1705Packed 1705 r1705Den 0 1536 1172 96 1077 r1705S0N1536 r1705S1536N1172
theorem r1705 : (∑ j : Row, |coeff 1705 j|) ≤ 8/10^11 :=
  close_row 1705 (p:=r1705Packed) (d:=r1705Den) (b:=1173) r1705Bits r1705Scale (by decide) r1705S0N2708
#print axioms r1705
end HopfSpec.MixedReport.FrozenRows.RowBatch
