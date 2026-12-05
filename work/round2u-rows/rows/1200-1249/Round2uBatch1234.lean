import Round2uBatch1234P0
import Round2uBatch1234P1
import Round2uBatch1234P2
import Round2uBatch1234P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1234S0N1536 : Budget r1234Packed 1234 r1234Den 0 1536 1118 := @join r1234Packed 1234 r1234Den 0 768 768 48 1070 r1234Part0 r1234Part1
private theorem r1234S1536N1172 : Budget r1234Packed 1234 r1234Den 1536 1172 2577 := @join r1234Packed 1234 r1234Den 1536 768 404 2552 25 r1234Part2 r1234Part3
private theorem r1234S0N2708 : Budget r1234Packed 1234 r1234Den 0 2708 3695 := @join r1234Packed 1234 r1234Den 0 1536 1172 1118 2577 r1234S0N1536 r1234S1536N1172
theorem r1234 : (∑ j : Row, |coeff 1234 j|) ≤ 8/10^11 :=
  close_row 1234 (p:=r1234Packed) (d:=r1234Den) (b:=3695) r1234Bits r1234Scale (by decide) r1234S0N2708
#print axioms r1234
end HopfSpec.MixedReport.FrozenRows.RowBatch
