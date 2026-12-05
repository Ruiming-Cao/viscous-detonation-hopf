import Round2uBatch1677P0
import Round2uBatch1677P1
import Round2uBatch1677P2
import Round2uBatch1677P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1677S0N1536 : Budget r1677Packed 1677 r1677Den 0 1536 96 := @join r1677Packed 1677 r1677Den 0 768 768 48 48 r1677Part0 r1677Part1
private theorem r1677S1536N1172 : Budget r1677Packed 1677 r1677Den 1536 1172 1080 := @join r1677Packed 1677 r1677Den 1536 768 404 1055 25 r1677Part2 r1677Part3
private theorem r1677S0N2708 : Budget r1677Packed 1677 r1677Den 0 2708 1176 := @join r1677Packed 1677 r1677Den 0 1536 1172 96 1080 r1677S0N1536 r1677S1536N1172
theorem r1677 : (∑ j : Row, |coeff 1677 j|) ≤ 8/10^11 :=
  close_row 1677 (p:=r1677Packed) (d:=r1677Den) (b:=1176) r1677Bits r1677Scale (by decide) r1677S0N2708
#print axioms r1677
end HopfSpec.MixedReport.FrozenRows.RowBatch
