import Round2uBatch1907P0
import Round2uBatch1907P1
import Round2uBatch1907P2
import Round2uBatch1907P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1907S0N1536 : Budget r1907Packed 1907 r1907Den 0 1536 96 := @join r1907Packed 1907 r1907Den 0 768 768 48 48 r1907Part0 r1907Part1
private theorem r1907S1536N1172 : Budget r1907Packed 1907 r1907Den 1536 1172 400 := @join r1907Packed 1907 r1907Den 1536 768 404 375 25 r1907Part2 r1907Part3
private theorem r1907S0N2708 : Budget r1907Packed 1907 r1907Den 0 2708 496 := @join r1907Packed 1907 r1907Den 0 1536 1172 96 400 r1907S0N1536 r1907S1536N1172
theorem r1907 : (∑ j : Row, |coeff 1907 j|) ≤ 8/10^11 :=
  close_row 1907 (p:=r1907Packed) (d:=r1907Den) (b:=496) r1907Bits r1907Scale (by decide) r1907S0N2708
#print axioms r1907
end HopfSpec.MixedReport.FrozenRows.RowBatch
