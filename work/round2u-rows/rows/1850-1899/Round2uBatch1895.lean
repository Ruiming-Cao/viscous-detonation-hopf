import Round2uBatch1895P0
import Round2uBatch1895P1
import Round2uBatch1895P2
import Round2uBatch1895P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1895S0N1536 : Budget r1895Packed 1895 r1895Den 0 1536 96 := @join r1895Packed 1895 r1895Den 0 768 768 48 48 r1895Part0 r1895Part1
private theorem r1895S1536N1172 : Budget r1895Packed 1895 r1895Den 1536 1172 409 := @join r1895Packed 1895 r1895Den 1536 768 404 384 25 r1895Part2 r1895Part3
private theorem r1895S0N2708 : Budget r1895Packed 1895 r1895Den 0 2708 505 := @join r1895Packed 1895 r1895Den 0 1536 1172 96 409 r1895S0N1536 r1895S1536N1172
theorem r1895 : (∑ j : Row, |coeff 1895 j|) ≤ 8/10^11 :=
  close_row 1895 (p:=r1895Packed) (d:=r1895Den) (b:=505) r1895Bits r1895Scale (by decide) r1895S0N2708
#print axioms r1895
end HopfSpec.MixedReport.FrozenRows.RowBatch
