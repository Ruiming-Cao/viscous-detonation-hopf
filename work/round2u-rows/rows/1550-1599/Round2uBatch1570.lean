import Round2uBatch1570P0
import Round2uBatch1570P1
import Round2uBatch1570P2
import Round2uBatch1570P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1570S0N1536 : Budget r1570Packed 1570 r1570Den 0 1536 96 := @join r1570Packed 1570 r1570Den 0 768 768 48 48 r1570Part0 r1570Part1
private theorem r1570S1536N1172 : Budget r1570Packed 1570 r1570Den 1536 1172 2283 := @join r1570Packed 1570 r1570Den 1536 768 404 2258 25 r1570Part2 r1570Part3
private theorem r1570S0N2708 : Budget r1570Packed 1570 r1570Den 0 2708 2379 := @join r1570Packed 1570 r1570Den 0 1536 1172 96 2283 r1570S0N1536 r1570S1536N1172
theorem r1570 : (∑ j : Row, |coeff 1570 j|) ≤ 8/10^11 :=
  close_row 1570 (p:=r1570Packed) (d:=r1570Den) (b:=2379) r1570Bits r1570Scale (by decide) r1570S0N2708
#print axioms r1570
end HopfSpec.MixedReport.FrozenRows.RowBatch
