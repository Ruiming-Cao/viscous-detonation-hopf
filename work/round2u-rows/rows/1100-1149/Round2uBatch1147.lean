import Round2uBatch1147P0
import Round2uBatch1147P1
import Round2uBatch1147P2
import Round2uBatch1147P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1147S0N1536 : Budget r1147Packed 1147 r1147Den 0 1536 519 := @join r1147Packed 1147 r1147Den 0 768 768 48 471 r1147Part0 r1147Part1
private theorem r1147S1536N1172 : Budget r1147Packed 1147 r1147Den 1536 1172 778 := @join r1147Packed 1147 r1147Den 1536 768 404 753 25 r1147Part2 r1147Part3
private theorem r1147S0N2708 : Budget r1147Packed 1147 r1147Den 0 2708 1297 := @join r1147Packed 1147 r1147Den 0 1536 1172 519 778 r1147S0N1536 r1147S1536N1172
theorem r1147 : (∑ j : Row, |coeff 1147 j|) ≤ 8/10^11 :=
  close_row 1147 (p:=r1147Packed) (d:=r1147Den) (b:=1297) r1147Bits r1147Scale (by decide) r1147S0N2708
#print axioms r1147
end HopfSpec.MixedReport.FrozenRows.RowBatch
