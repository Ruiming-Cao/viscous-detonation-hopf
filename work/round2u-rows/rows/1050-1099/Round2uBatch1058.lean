import Round2uBatch1058P0
import Round2uBatch1058P1
import Round2uBatch1058P2
import Round2uBatch1058P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1058S0N1536 : Budget r1058Packed 1058 r1058Den 0 1536 1640 := @join r1058Packed 1058 r1058Den 0 768 768 48 1592 r1058Part0 r1058Part1
private theorem r1058S1536N1172 : Budget r1058Packed 1058 r1058Den 1536 1172 2183 := @join r1058Packed 1058 r1058Den 1536 768 404 2156 27 r1058Part2 r1058Part3
private theorem r1058S0N2708 : Budget r1058Packed 1058 r1058Den 0 2708 3823 := @join r1058Packed 1058 r1058Den 0 1536 1172 1640 2183 r1058S0N1536 r1058S1536N1172
theorem r1058 : (∑ j : Row, |coeff 1058 j|) ≤ 8/10^11 :=
  close_row 1058 (p:=r1058Packed) (d:=r1058Den) (b:=3823) r1058Bits r1058Scale (by decide) r1058S0N2708
#print axioms r1058
end HopfSpec.MixedReport.FrozenRows.RowBatch
