import Round2uBatch1984P0
import Round2uBatch1984P1
import Round2uBatch1984P2
import Round2uBatch1984P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1984S0N1536 : Budget r1984Packed 1984 r1984Den 0 1536 96 := @join r1984Packed 1984 r1984Den 0 768 768 48 48 r1984Part0 r1984Part1
private theorem r1984S1536N1172 : Budget r1984Packed 1984 r1984Den 1536 1172 240 := @join r1984Packed 1984 r1984Den 1536 768 404 215 25 r1984Part2 r1984Part3
private theorem r1984S0N2708 : Budget r1984Packed 1984 r1984Den 0 2708 336 := @join r1984Packed 1984 r1984Den 0 1536 1172 96 240 r1984S0N1536 r1984S1536N1172
theorem r1984 : (∑ j : Row, |coeff 1984 j|) ≤ 8/10^11 :=
  close_row 1984 (p:=r1984Packed) (d:=r1984Den) (b:=336) r1984Bits r1984Scale (by decide) r1984S0N2708
#print axioms r1984
end HopfSpec.MixedReport.FrozenRows.RowBatch
